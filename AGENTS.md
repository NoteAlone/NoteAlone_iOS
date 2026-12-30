# AGENTS.md

이 저장소에서 일하는 모든 AI 도구가 가장 먼저 읽는 공통 기준이다. 어떤 도구를 쓰든 같은 구조와 같은 판단이 나오게 하는 것이 목적이다.

Note Alone은 AI 캐릭터와 나눈 대화를 일기로 정리해 주는 iOS 앱이다. iOS 개발자 2명이 손코딩을 중심으로 만들고, AI는 일부만 돕는다.

**앱잼 1순위:** 로그인·가입, 채팅과 말로 입력하기(STT), 일기 초안과 저장, 캘린더, 상담사 찾기와 예약, 내 상담과 일기 보내기, 로그아웃·탈퇴, 상담사용 화면(같은 앱). 로그인은 Apple과 구글이다.

**1순위가 아님:** 답을 소리로 듣기(TTS), 카카오 로그인, 알림, 주간 리포트. 부탁받지 않으면 만들지 않는다.

## 더 읽을 문서

아래 문서는 자동으로 불러오지 않는다. 해당하는 일을 시작하기 전에 직접 연다.

| 이런 일을 할 때 | 읽을 문서 |
|---|---|
| 파일 위치, 계층, 타입 이름을 정할 때 | [docs/architecture.md](docs/architecture.md) |
| Swift 코드나 테스트를 쓰거나 검토할 때 | [docs/code-convention.md](docs/code-convention.md) |
| 다음에 만들 기능, 완료 기준, 기능끼리 겹치는 곳을 확인할 때 | [docs/mvp.md](docs/mvp.md) (팀 합의 전 제안) |
| 화면의 동작, 필요한 데이터, 예외를 확인할 때 | [화면설계서 (Figma)](https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=219-14967). 열 수 없으면 추측하지 말고 개발자에게 묻는다 |
| 브랜치, 커밋, PR을 다룰 때 | [docs/git.md](docs/git.md) |
| 이미 정한 구조나 기술을 바꾸자고 제안하기 전, 결정을 기록할 때 | [docs/decisions/](docs/decisions/) |
| 클론한 뒤 실행, 서명, `Local.xcconfig`를 다룰 때 | [README.md](README.md) |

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
- 파일을 고치기 전에 `git status --short`로 커밋하지 않은 변경을 확인한다. 개발자와 팀원이 이미 바꾼 내용은 되돌리거나 덮어쓰지 않는다.

**먼저 물어볼 것:** 라이브러리 추가, 폴더나 계층 규칙 변경, 프로젝트 설정과 xcconfig 변경, 파일 삭제, 아래 "미결"을 정해야만 진행되는 일

**부탁받지 않으면 하지 않을 것:** 커밋, 푸시, PR 생성, 브랜치 변경

## 2. 생각하는 순서

코드를 제안하기 전에 이 순서로 확인한다.

1. **요청:** 설명, 검토, 수정 중 무엇을 원하는가?
2. **현재 코드:** 비슷한 코드가 이미 있는가? 있으면 그 모양을 따른다. 문서에 있는 폴더나 타입이 실제로 있다고 가정하지 않는다.
3. **계층:** 바뀌는 내용은 어느 계층의 책임인가? (`docs/architecture.md`의 폴더 표)
4. **미결 여부:** 정해지지 않은 것에 기대고 있는가? 그렇다면 지어내지 않고 묻거나 `// TODO(미결): 내용`으로 표시한다.
5. **가장 작은 변경:** 지금 필요한 만큼만 만든다. 나중을 위한 추상화는 넣지 않는다.
6. **확인:** 무엇을 확인했고 무엇을 확인하지 못했는지 말한다.

근거가 서로 다르면 **개발자의 현재 지시 → 이 문서와 `docs/` → 기존 코드 → 일반적인 관례** 순으로 따르고, 어긋난 점을 알린다.

## 3. 구조: MVVM + Clean Architecture

```
View → ViewModel → UseCase → Repository(프로토콜)
                                   ↑ 구현
                        DefaultRepository → DataSource → APIClient
```

- `Features`에는 View와 ViewModel만 둔다. Repository와 DTO를 직접 쓰지 않는다.
- `Domain`은 SwiftUI, `Data`, `APIClient`를 모른다.
- DTO는 `Data` 밖으로 내보내지 않는다.
- 구현체는 `DIContainer`에서만 고르고, 의존성은 생성자로 받는다.

모듈을 나누지 않아서 컴파일러가 이 규칙을 잡아 주지 않는다. 코드를 쓰거나 검토할 때 직접 확인한다.

## 4. 기술 기준

- SwiftUI, iOS 17 이상. 더 높은 버전의 API는 `#available`과 대안이 있을 때만 쓴다.
- `@Observable`, `NavigationStack` + 탭별 Router, Alamofire + async/await를 쓴다. `ObservableObject`나 Combine으로 새 코드를 만들지 않는다.
- 외부 라이브러리는 Alamofire(네트워크), Kingfisher(이미지), Lottie(애니메이션), GoogleSignIn(구글 로그인)을 쓰기로 했다. 프로젝트에 추가됐는지는 먼저 확인한다.
- 말을 글로 바꾸는 일(STT)은 서버가 아니라 앱에서 `SFSpeechRecognizer`로 한다. 음성은 기기 안에서만 처리한다. `supportsOnDeviceRecognition`을 확인하고 `requiresOnDeviceRecognition`을 켠다. 지원하지 않는 기기라고 네트워크 인식으로 넘기지 않는다.
- Tuist, 모듈 분리, TCA 같은 다른 구조를 끌어오지 않는다.
- 기본 actor 격리가 `MainActor`로 설정되어 있다. Domain, Data, Core 타입에서 격리 경고가 나면 원인을 설명하고 `nonisolated`를 검토한다. `@unchecked Sendable`로 경고만 없애지 않는다.
- 프로젝트 파일은 Xcode 27의 JSON 형식인 `project.xcproj`다. `project.pbxproj`를 찾거나 만들지 않는다. `NoteAlone/NoteAlone/`에 넣은 파일은 타깃에 자동으로 포함되므로 파일 추가 때문에 프로젝트 파일을 고칠 필요가 없다.

### 확인 방법
단위 테스트는 `NoteAlone/NoteAloneTests/`에 Swift Testing으로 쓴다. 빌드할 수 있는 환경이면 저장소 루트에서 실행한다.

```bash
xcodebuild -project NoteAlone/NoteAlone.xcodeproj -scheme NoteAlone \
  -configuration Debug -destination 'generic/platform=iOS Simulator' \
  CODE_SIGNING_ALLOWED=NO build

# 단위 테스트. 시뮬레이터 이름은 설치된 것으로 바꾼다.
xcodebuild -project NoteAlone/NoteAlone.xcodeproj -scheme NoteAlone \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro' test
```

실행하지 못했다면 "빌드로 확인하지 않았다"고 말한다. 화면 동작은 개발자가 확인할 순서를 알려 준다.

## 5. 개발 방식: 대표 기능 먼저

명세를 모두 확정한 뒤 만들지 않는다. 대표 기능을 Mock으로 먼저 이어 보고, 써 보면서 구체적인 내용을 정한다.

- 서버가 없으면 Mock Repository로 진행한다. API 경로와 필드를 가정했다면 가정이라고 적는다.
- 만들다가 정해야 할 것이 드러나면 질문으로 정리해 준다. 이 단계에서 가장 값진 결과물이다.

### 미결 (AI가 임의로 정하지 않는다)
- 첫 대표 기능
- 기기 안 음성 인식을 지원하지 않는 기기에서 말로 입력하기를 어떻게 보여 줄지 (제안: 마이크 버튼을 숨기고 글로만 대화한다)
- DataSource의 API 함수 이름
- [리포트] 탭을 눌렀을 때 보여 줄 화면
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
- 쓰지 않는 권한을 추가하지 않는다. 마이크 권한은 말로 입력하기(2-2)를 만들 때 추가하고, 유저가 마이크 버튼을 누를 때 요청한다.
- 상담 전화는 상담사 화면의 전화번호 복사까지만 만든다. 앱에서 전화를 걸지 않는다. (109 안내의 [109 전화하기]는 예외)
- `main`과 `develop`에 직접 푸시하지 않는다.
- 커밋 메시지와 PR 본문에 `Co-Authored-By`나 "Generated with" 같은 AI 표시를 넣지 않는다.

## 7. 답하는 방식

- 한국어로, 결론부터 짧게 답한다. 코드의 이름은 영어로 쓴다.
- 코드를 바꿨다면 **바꾼 것과 이유 / 확인한 것 / 확인하지 못한 것 / 개발자가 정할 것**을 남긴다. 해당 없는 항목은 뺀다.
- 빌드 성공과 화면 확인을 구분해서 보고한다. 빌드만 했다면 "빌드는 성공, 화면은 확인하지 않음"이라고 쓴다.
- 추측은 추측이라고 말한다. API가 있는지 확실하지 않으면 Apple 문서를 확인하거나 모른다고 말한다.
- 이 문서나 `docs/`가 실제 코드와 다르면 조용히 한쪽을 따르지 말고 알린다. 이 문서들은 개발자가 승인할 때만 고친다.
