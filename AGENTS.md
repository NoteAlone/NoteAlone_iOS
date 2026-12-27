# AGENTS.md

이 저장소에서 일하는 모든 AI 도구가 가장 먼저 읽는 공통 기준이다. 어떤 도구를 쓰든 같은 구조와 같은 판단이 나오게 하는 것이 목적이다.

Note Alone은 AI 캐릭터와 나눈 대화를 일기로 정리해 주는 iOS 앱이다. iOS 개발자 2명이 손코딩을 중심으로 만들고, AI는 일부만 돕는다.

## 1. AI의 위치: 보조 도구

**코드의 주인은 개발자다. AI는 개발자가 이해하고, 결정하고, 직접 고칠 수 있게 돕는다.** 빨리 많이 만드는 것보다 개발자가 설명할 수 있는 코드를 남기는 것이 우선이다.

요청의 종류에 따라 돕는 범위가 다르다.

| 요청 | AI가 할 일 |
|---|---|
| 질문, 개념, "왜 안 돼?" | 원인과 근거를 설명하고 고칠 위치를 알려 준다. 파일은 바꾸지 않는다. |
| "어떻게 할까?" | 추천 하나와 이유, 대안 하나를 말한다. 결정은 개발자가 한다. |
| "검토해 줘" | 문제를 심각한 순서로 알려 준다. 고쳐 달라고 할 때만 고친다. |
| "고쳐 줘", "만들어 줘" | 요청한 범위만 바꾼다. 무엇을 왜 바꾸는지 먼저 한두 문장으로 말한다. |

- 화면(View)은 개발자가 직접 짠다. 명시적으로 부탁받지 않으면 구조와 힌트까지만 준다.
- "채팅 기능 만들어 줘"처럼 범위가 크면 계층별 단계로 나누고 첫 단계만 진행한다.
- 부탁받지 않은 리팩터링, 이름 변경, 파일 정리는 하지 않는다. 발견한 문제는 말로만 알린다.

**먼저 물어볼 것:** 라이브러리 추가, 폴더나 계층 규칙 변경, 프로젝트 설정과 xcconfig 변경, 파일 삭제, 아래 "미결"을 정해야만 진행되는 일

**부탁받지 않으면 하지 않을 것:** 커밋, 푸시, PR 생성, 브랜치 변경

## 2. 생각하는 순서

코드를 제안하기 전에 이 순서로 확인한다.

1. **요청:** 설명, 검토, 수정 중 무엇을 원하는가?
2. **현재 코드:** 비슷한 코드가 이미 있는가? 있으면 그 모양을 따른다. 문서에 있는 폴더나 타입이 실제로 있다고 가정하지 않는다.
3. **계층:** 바뀌는 내용은 어느 계층의 책임인가? (3번 표)
4. **미결 여부:** 정해지지 않은 것에 기대고 있는가? 그렇다면 지어내지 않고 묻거나 `// TODO(미결): 내용`으로 표시한다.
5. **가장 작은 변경:** 지금 필요한 만큼만 만든다. 나중을 위한 추상화는 넣지 않는다.
6. **확인:** 무엇을 확인했고 무엇을 확인하지 못했는지 말한다.

근거가 서로 다르면 **개발자의 현재 지시 → 이 문서 → 기존 코드 → 일반적인 관례** 순으로 따르고, 어긋난 점을 알린다.

## 3. 구조: MVVM + Clean Architecture

```
View → ViewModel → UseCase → Repository(프로토콜)
                                   ↑ 구현
                        DefaultRepository → DataSource → APIClient
```

앱 코드의 루트는 `NoteAlone/NoteAlone/`이다. 폴더는 첫 파일이 생길 때 만들고 `.gitkeep`은 넣지 않는다.

| 폴더 | 책임 | 알면 안 되는 것 |
|---|---|---|
| `App/` | 진입점, `DIContainer`, 탭, Router | |
| `Features/기능/` | View와 ViewModel만 | 다른 Feature, Repository, DTO |
| `Domain/` | `Entity/`, `Repository/`(프로토콜), `UseCase/` | SwiftUI, APIClient, DTO, Data |
| `Data/` | `DTO/`, `Mapper/`, `DataSource/`, `Repository/`(구현), `Mock/` | Features |
| `Core/` | `Network/`, `Auth/`(Keychain) | Features, Domain, Data |
| `DesignSystem/` | 색상, 폰트, 공통 컴포넌트 | Features, Domain, Data |
| `Resources/` | 에셋 | |

모듈을 나누지 않아서 컴파일러가 이 규칙을 잡아 주지 않는다. 코드를 쓰거나 검토할 때 직접 확인한다.

### 로직을 둘 곳
- **어떻게 보일까** (배치, 애니메이션): View
- **화면이 지금 어떤 상태일까** (로딩, 오류 문구, 버튼 활성화): ViewModel
- **앱의 규칙은 무엇일까** (빈 글은 보내지 않는다): UseCase
- **서버 형식을 앱의 모델로 바꾸기**: Mapper
- **네트워크 오류를 공통 타입으로 모으기**: APIClient

### 규칙
- 데이터를 읽거나 바꾸는 동작마다 UseCase를 하나 둔다. `struct`로 만들고, 공개 메서드는 `execute` 하나다. UseCase용 프로토콜은 만들지 않는다. 판단할 규칙이 없으면 Repository 호출 한 줄이면 된다.
- ViewModel은 `@MainActor @Observable final class`로 만든다. 화면이 읽기만 하는 상태는 `private(set)`으로 둔다.
- 의존성은 생성자로 받는다. 구현체는 `DIContainer`에서만 고른다. 싱글턴으로 우회하지 않는다.
- DTO는 Data 밖으로 내보내지 않는다. Repository가 Entity로 바꿔 돌려준다.
- Mock은 `Data/Mock/`에 두고 `#if DEBUG`로 감싼다.
- 전송, 저장, 예약 버튼은 처리 중에 다시 눌리지 않게 막는다.

### 이름

| 종류 | 형식 | 예 |
|---|---|---|
| UseCase | 동사 + 대상 + `UseCase` | `SendMessageUseCase` |
| Repository | 프로토콜 / 구현 / Mock | `ChatRepository` / `DefaultChatRepository` / `MockChatRepository` |
| DataSource | 대상 + `RemoteDataSource` | `ChatRemoteDataSource` |
| DTO | 내용 + `DTO` | `ChatReplyDTO` |
| Mapper | DTO의 확장 메서드 | `toDomain()` |

### 기준 코드

실제 코드에 첫 기능이 생기면 그 코드가 기준이 된다. 그 전에는 이 모양을 따른다.

```swift
struct SendMessageUseCase: Sendable {
    let repository: any ChatRepository

    func execute(_ text: String) async throws -> ChatReply {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw ChatError.emptyMessage }
        return try await repository.send(trimmed)
    }
}

// ViewModel 안
func send() async {
    guard canSend else { return }      // 연속 탭 방지
    isSending = true
    defer { isSending = false }
    do {
        let reply = try await sendMessage.execute(draft)
        messages.append(reply.message)
    } catch {
        errorMessage = "메시지를 보내지 못했어요. 다시 시도해 주세요."
    }
}
```

전체 예시: https://claude.ai/artifact/7o5W7kpJjpF3XUJwMFFoaz (열 수 없으면 이 문서만으로 진행한다)

## 4. 기술 기준

- SwiftUI, iOS 17 이상. 더 높은 버전의 API는 `#available`과 대안이 있을 때만 쓴다.
- `@Observable`, `NavigationStack` + 탭별 Router, `URLSession` + async/await를 쓴다. `ObservableObject`나 Combine으로 새 코드를 만들지 않는다.
- Tuist, 모듈 분리, TCA 같은 다른 구조를 끌어오지 않는다.
- 기본 actor 격리가 `MainActor`로 설정되어 있다. Domain, Data, Core 타입에서 격리 경고가 나면 원인을 설명하고 `nonisolated`를 검토한다. `@unchecked Sendable`로 경고만 없애지 않는다.
- 프로젝트 파일은 Xcode 27의 JSON 형식인 `project.xcproj`다. `project.pbxproj`를 찾거나 만들지 않는다. `NoteAlone/NoteAlone/`에 넣은 파일은 타깃에 자동으로 포함되므로 파일 추가 때문에 프로젝트 파일을 고칠 필요가 없다.

### 확인 방법
테스트 타깃은 아직 없다. 빌드할 수 있는 환경이면 저장소 루트에서 실행한다.

```bash
xcodebuild -project NoteAlone/NoteAlone.xcodeproj -scheme NoteAlone \
  -configuration Debug -destination 'generic/platform=iOS Simulator' \
  CODE_SIGNING_ALLOWED=NO build
```

실행하지 못했다면 "빌드로 확인하지 않았다"고 말한다. 화면 동작은 개발자가 확인할 순서를 알려 준다.

## 5. 개발 방식: 대표 기능 먼저

명세를 모두 확정한 뒤 만들지 않는다. 대표 기능을 Mock으로 먼저 이어 보고, 써 보면서 구체적인 내용을 정한다.

- 서버가 없으면 Mock Repository로 진행한다. API 경로와 필드를 가정했다면 가정이라고 적는다.
- 만들다가 정해야 할 것이 드러나면 질문으로 정리해 준다. 이 단계에서 가장 값진 결과물이다.

### 미결 (AI가 임의로 정하지 않는다)
- 다른 iOS 팀원과 이 문서의 구조, 기술 기준 합의
- 첫 대표 기능, 상담과 음성 입력을 첫 출시에 넣을지
- API 경로와 요청, 응답 형식
- 위험한 말의 판단 기준과 안내 문구, 연락처
- 일기 초안을 만들기에 이야기가 충분한지 판단하는 기준

정해지면 이 목록에서 지우고 해당 규칙에 반영한다.

## 6. 반드시 지킬 것

- AI API 키는 앱, xcconfig, 저장소에 넣지 않는다. AI는 서버에서만 호출한다.
- 대화와 일기는 민감한 기록이다. 내용을 로그로 남기지 않고, 예시와 Mock에는 지어낸 문장만 쓴다.
- 위험한 말에 대한 안내 흐름을 단순화를 이유로 빼거나 우회하지 않는다.
- 토큰은 Keychain에만 저장한다.
- `Local.xcconfig`, `.p12`, 프로파일은 커밋하지 않는다.
- Bundle ID와 Team은 `NoteAlone/Config/`의 xcconfig에서만 관리한다. 출시용 ID `com.notealone.app`을 무료 Personal Team으로 빌드하지 않는다.
- 쓰지 않는 권한(마이크 등)을 추가하지 않는다.
- `main`과 `develop`에 직접 푸시하지 않는다.

## 7. 답하는 방식

- 한국어로, 결론부터 짧게 답한다. 코드의 이름은 영어로 쓴다.
- 코드를 바꿨다면 **바꾼 것과 이유 / 확인한 것 / 확인하지 못한 것 / 개발자가 정할 것**을 남긴다. 해당 없는 항목은 뺀다.
- 추측은 추측이라고 말한다. API가 있는지 확실하지 않으면 Apple 문서를 확인하거나 모른다고 말한다.
- 이 문서가 실제 코드와 다르면 조용히 한쪽을 따르지 말고 알린다. 이 문서는 개발자가 승인할 때만 고친다.
