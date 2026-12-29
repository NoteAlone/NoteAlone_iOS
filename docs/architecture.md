# 앱 구조

MVVM + Clean Architecture의 폴더별 책임, 이름 규칙, 기준 코드를 정리한 문서다. 이 구조를 고른 이유는 [결정 기록](decisions/2026-12-27-clean-architecture.md)에 있다.

- 상태: 확정 (2026-12-29 iOS 팀 합의)
- 확인일: 2026-12-29 (아직 기능 코드가 없어 아래 폴더는 대부분 만들어지지 않았다)

## 호출 순서

```
View → ViewModel → UseCase → Repository(프로토콜)
                                   ↑ 구현
                        DefaultRepository → DataSource → APIClient
```

## 폴더와 책임

앱 코드의 루트는 `NoteAlone/NoteAlone/`이다. 폴더는 첫 파일이 생길 때 만들고 `.gitkeep`은 넣지 않는다.

| 폴더 | 책임 | 알면 안 되는 것 |
|---|---|---|
| `App/` | 진입점, `DIContainer`, 첫 갈래(로그인 전·유저·상담사), 탭, Router | |
| `Features/기능/` | View와 ViewModel만 | 다른 Feature, Repository, DTO |
| `Domain/` | `Entity/`, `Repository/`(프로토콜), `UseCase/` | SwiftUI, APIClient, DTO, Data |
| `Data/` | `DTO/`, `Mapper/`, `DataSource/`, `Repository/`(구현), `Mock/` | Features |
| `Core/` | `Network/`, `Auth/`(Keychain), `Speech/`(말을 글로 바꾸기) | Features, Domain, Data |
| `DesignSystem/` | 색상, 폰트, 공통 컴포넌트 | Features, Domain, Data |
| `Resources/` | 에셋 | |

모듈을 나누지 않아서 컴파일러가 이 규칙을 잡아 주지 않는다. 코드를 쓰거나 검토할 때 직접 확인한다.

### Features 안의 폴더

탭이 아니라 기능으로 나눈다. 괄호는 화면설계서의 명세 번호다. 화면이 여러 개인 기능은 화면별로 한 번 더 나눈다. 예: `Counseling/Reservation/`

| 폴더 | 화면 |
|---|---|
| `Auth/` | 로그인과 가입 (1-1, 1-2), 상담사 로그인 (11-1) |
| `Chat/` | 글로 대화하기, 말로 입력하기 (2-1, 2-2) |
| `Diary/` | 일기 초안, 고치기, 저장 (3-1 ~ 3-3), 일기 상세 |
| `Calendar/` | 캘린더 (4-1, 4-2) |
| `Counseling/` | 유저의 상담 (6-1 ~ 6-3, 7-1, 7-3, 8-1 ~ 8-3) |
| `Report/` | 리포트 탭 (보여 줄 화면은 미정) |
| `My/` | 로그아웃, 탈퇴 (10-3) |
| `Counselor/` | 상담사가 보는 화면 (11-2 ~ 11-5) |

### 외부 라이브러리와 프레임워크를 import하는 곳

| 대상 | import하는 곳 | 다른 곳에서 쓰는 법 |
|---|---|---|
| Alamofire | `Core/Network/` | DataSource가 `APIClient`를 부른다. `AFError`는 `APIClient`에서 공통 오류로 바꾼다 |
| 음성 인식 프레임워크 | `Core/Speech/` | `DefaultSpeechRepository`가 바로 쓴다. 서버를 부르지 않으므로 DTO와 DataSource는 만들지 않는다. 음성은 기기 안에서만 처리한다 |
| Kingfisher, Lottie | `DesignSystem/` | 공통 View로 감싸고 `Features/`는 그 View만 쓴다 |

### 파일과 폴더

- 파일 하나에 주요 타입 하나를 두고, 파일 이름은 타입 이름과 같게 한다.
- Endpoint는 그것을 쓰는 DataSource 옆에 둔다. Mapper 파일 이름은 `DTO 이름+Mapper`다.
- `UseCase/`와 `DTO/`는 처음에는 나누지 않고, 찾기 불편해지면 기능별 폴더로 나눈다.
- `Utils`, `Common`, `Helper` 폴더는 만들지 않는다.

## 앱의 첫 갈래

유저와 상담사가 같은 앱을 쓴다. `App/`이 로그인 상태를 보고 셋 중 하나만 보여 준다. 괄호는 화면설계서의 명세 번호다.

| 상태 | 보여 줄 화면 |
|---|---|
| 로그인 전 | 로그인 (1-1) |
| 유저 | 탭 4개: 일기, 리포트, 상담, My |
| 상담사 | 탭 3개: 예약, 가능한 시간, 내 소개 (11-2, 11-3, 11-5) |

- 한 휴대폰에서는 둘 중 하나로만 로그인한다. 로그아웃하면 로그인 전으로 돌아가고, 앞 사람의 화면 상태를 남기지 않는다.
- 상담사 화면은 `Features/Counselor/` 아래에 모은다.

## 화면 이동

- 탭마다 `NavigationStack`과 Router를 하나씩 둔다.
- Feature는 다른 Feature의 화면을 직접 만들지 않는다. "상담을 눌렀다"는 사실과 ID만 클로저로 알리고, 어느 화면을 열지는 `App/`이 정한다. (예: 캘린더 4-2 → 상담 상세 7-3)
- 같은 화면을 여러 곳에서 열면 지금 탭의 스택에 쌓는다. 그래야 뒤로 갔을 때 들어온 화면으로 돌아간다. (7-3은 My, 상담 관리, 캘린더에서 열린다)
- 흐름이 끝나 다른 탭으로 옮길 때도 `App/`이 탭과 스택을 함께 바꾼다. (예약 완료 6-3 → 상담 관리 7-1)

## 하루의 기준

일기와 대화의 하루는 **새벽 4시**에 바뀐다(2-1, 3-1, 3-3, 4-1). 이 계산은 `Domain/`의 한곳에만 두고, 화면이나 Repository에서 다시 계산하지 않는다.

- 현재 시각은 밖에서 받는다. 그래야 새벽 3시 59분과 4시를 테스트할 수 있다.
- 대화 도중에 4시가 지나면 대화를 시작한 날의 대화로 본다.
- 상담 날짜와 시간에는 쓰지 않는다. 상담은 실제 시각을 따른다.

## 쓰던 글 보관

일기 고치기(3-2)는 고친 내용을 자동으로 남기고, 같은 날에는 앱을 껐다 켜도 이어 쓸 수 있어야 한다. 쓰던 글은 `Data/DataSource/`의 `DiaryDraftLocalDataSource`가 기기에 저장하고, 다른 데이터처럼 Repository를 거쳐 쓴다.

- 민감한 글이므로 `UserDefaults`에 두지 않는다. 파일로 저장하고 iOS 파일 보호(`.completeFileProtection`)를 켠다.
- 계정별로 나눠 저장해 다른 계정에 보이지 않게 한다. 탈퇴하면 지운다.
- `// TODO(미결)`: 다른 휴대폰에서도 이어 쓸지. 그렇게 정하면 서버 저장이 필요하다.

## 새 화면을 추가할 때

화면(View)을 먼저 짜고, 거기서 상태와 규칙을 안쪽 계층으로 나눈다. 이미 있는 것은 다시 만들지 않고, 필요 없는 단계는 건너뛴다. 예는 채팅(2-1)이다.

| 순서 | 할 일 | 위치 | 예 |
|---|---|---|---|
| 1 | 화면설계서에서 상태, 데이터, 필수 예외, [미정]을 확인한다 | Figma | 대화 중, 답을 기다리는 중, 답을 받지 못함 |
| 2 | 지어낸 값으로 화면을 그린다 | `Features/기능/` | `ChatView` |
| 3 | View에 있는 상태와 행동을 옮긴다 | `Features/기능/` | `ChatViewModel` |
| 4 | 화면에 필요한 모델을 만든다 | `Domain/Entity/` | `ChatMessage`, `ChatReply` |
| 5 | 데이터를 주고받을 약속을 프로토콜로 정한다 | `Domain/Repository/` | `ChatRepository` |
| 6 | 읽거나 바꾸는 동작마다 UseCase를 만들고, ViewModel이 지어낸 값 대신 부르게 한다 | `Domain/UseCase/` | `SendMessageUseCase` |
| 7 | 성공과 실패를 모두 돌려줄 수 있는 Mock을 만들고 `DIContainer`에 연결한다 | `Data/Mock/`, `App/` | `MockChatRepository` |
| 8 | 화면으로 들어오고 나가는 길을 잇는다 | `App/` | 일기 탭의 Router |
| 9 | 직접 눌러 보며 1번에서 확인한 상태와 예외를 본다 | 시뮬레이터, iPhone | |

두 사람이 같이 쓰는 Entity와 Repository 프로토콜은 예외로 먼저 만든다. 목록은 [mvp.md](mvp.md#먼저-맞출-것)에 있다.

서버 API가 정해지면 `DTO → DataSource → Mapper → DefaultRepository`를 만들고 `DIContainer`에서 Mock과 바꾼다. 이때 Domain과 Features를 고쳐야 한다면 5번의 약속이 서버와 맞는지 먼저 살펴본다.

기능별 순서와 완료 기준은 [mvp.md](mvp.md)에 있다.

## 로직을 둘 곳

- **어떻게 보일까** (배치, 애니메이션): View
- **화면이 지금 어떤 상태일까** (로딩, 오류 문구, 버튼 활성화): ViewModel
- **앱의 규칙은 무엇일까** (빈 글은 보내지 않는다): UseCase
- **서버 형식을 앱의 모델로 바꾸기**: Mapper
- **네트워크 오류를 공통 타입으로 모으기**: APIClient

## 규칙

- 데이터를 읽거나 바꾸는 동작마다 UseCase를 하나 둔다. `struct`로 만들고, 공개 메서드는 `execute` 하나다. UseCase용 프로토콜은 만들지 않는다. 판단할 규칙이 없으면 Repository 호출 한 줄이면 된다.
- ViewModel은 `@MainActor @Observable final class`로 만든다. 화면이 읽기만 하는 상태는 `private(set)`으로 둔다.
- 의존성은 생성자로 받는다. 구현체는 `DIContainer`에서만 고른다. 싱글턴으로 우회하지 않는다.
- DTO는 Data 밖으로 내보내지 않는다. Repository가 Entity로 바꿔 돌려준다.
- Mock은 화면 확인용이다. `Data/Mock/`에 두고 `#if DEBUG`로 감싼다. 테스트에는 Spy를 쓴다. ([테스트 규칙](code-convention.md#테스트))
- 전송, 저장, 예약 버튼은 처리 중에 다시 눌리지 않게 막는다.

## 이름

대소문자, 약어, 함수 이름 같은 나머지 규칙은 [code-convention.md](code-convention.md)에 있다.

| 종류 | 형식 | 예 |
|---|---|---|
| UseCase | 동사 + 대상 + `UseCase` | `SendMessageUseCase` |
| Repository | 프로토콜 / 구현 / Mock | `ChatRepository` / `DefaultChatRepository` / `MockChatRepository` |
| DataSource | 대상 + `RemoteDataSource` / `LocalDataSource` | `ChatRemoteDataSource` / `DiaryDraftLocalDataSource` |
| DTO | 내용 + `RequestDTO` / `ResponseDTO` | `ChatRequestDTO` / `ChatResponseDTO` |
| Mapper | DTO의 확장 메서드 | `toDomain()` |

## 기준 코드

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
        let reply = try await sendMessageUseCase.execute(draft)
        messages.append(reply.message)
    } catch {
        errorMessage = "메시지를 보내지 못했어요. 다시 시도해 주세요."
    }
}
```

전체 예시: https://claude.ai/artifact/7o5W7kpJjpF3XUJwMFFoaz (열 수 없으면 이 문서만으로 진행한다)
