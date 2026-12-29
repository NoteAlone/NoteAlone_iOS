# NoteAlone_iOS

39 SOPT appjam Note Alone iOS

AI 캐릭터와 나눈 대화를 일기로 정리해 주는 iOS 앱입니다.

## 필요한 것

- Xcode 27 이상. 프로젝트 파일이 JSON 형식(`project.xcproj`)이라 이전 버전에서는 열리지 않습니다.
- 실기기 실행: iOS 17 이상 iPhone과 Apple 계정

## 처음 실행하기

### 1. 클론하기

```bash
git clone https://github.com/NoteAlone/NoteAlone_iOS.git
cd NoteAlone_iOS
```

### 2. `Local.xcconfig` 만들기

사람마다 값이 달라서 커밋하지 않는 파일입니다. `NoteAlone/Config/Local.xcconfig`를 직접 만들고 아래 두 줄을 넣습니다.

```
DEV_NAME = 내이름
DEVELOPMENT_TEAM = 내팀ID
```

| 값 | 쓰는 곳 | 적는 법 |
|---|---|---|
| `DEV_NAME` | 개발용 Bundle ID `com.notealone.app.dev.내이름` | 영문 소문자와 숫자만. 팀원과 겹치지 않게 |
| `DEVELOPMENT_TEAM` | 실기기 서명 | 10자리 팀 ID. 시뮬레이터만 쓴다면 이 줄은 빼도 됩니다 |

이 파일이 없으면 `DEV_NAME`은 `local`이 됩니다. 시뮬레이터에서는 그대로 실행해도 됩니다.

<details>
<summary>팀 ID 찾는 법</summary>

Xcode 설정에서 Apple 계정을 추가하고 Apple Development 인증서를 만든 뒤, 터미널에서 실행합니다.

```bash
security find-certificate -c "Apple Development" -p | openssl x509 -noout -subject
```

결과에서 `OU` 뒤의 10자리가 팀 ID입니다. 이름 옆 괄호 안의 값은 팀 ID가 아닙니다. 인증서가 여러 개면 하나만 나오니 `O` 뒤의 팀 이름이 맞는지 확인하세요.

</details>

### 3. 실행하기

1. `NoteAlone/NoteAlone.xcodeproj`를 엽니다.
2. `NoteAlone` 스킴과 시뮬레이터 또는 iPhone을 고릅니다.
3. `⌘R`로 실행합니다.

iPhone에서 처음 실행할 때는 기기 설정에서 개발자 모드를 켜야 합니다.

## 코드 포맷

들여쓰기와 줄바꿈은 [SwiftFormat](https://github.com/nicklockwood/SwiftFormat) 0.64.8 이상으로 맞춥니다. 설정은 `.swiftformat`에 있습니다.

```bash
brew install swiftformat   # 처음 한 번. 버전이 낮으면 brew upgrade swiftformat
swiftformat .              # 커밋하기 전에 저장소 루트에서 실행
```

파일을 바꾸지 않고 확인만 하려면 `swiftformat . --lint`를 실행합니다. import 순서는 고쳐 주지 않으므로 [코드 규칙](docs/code-convention.md)에 맞춰 직접 정리합니다.

## 주의할 점

- Xcode의 Signing & Capabilities에서 Team이나 Bundle ID를 바꾸지 마세요. 개인 값이 `project.xcproj`에 저장되고 xcconfig보다 먼저 적용됩니다. 값은 `Local.xcconfig`에서만 바꿉니다.
- 무료 Personal Team으로 Release를 빌드하지 마세요. Release는 출시용 ID `com.notealone.app`을 씁니다.
- `Local.xcconfig`, 인증서, 프로파일, API 키는 커밋하지 않습니다.

## 문서

| 문서 | 내용 |
|---|---|
| [docs/architecture.md](docs/architecture.md) | 폴더별 책임, 이름 규칙, 기준 코드 |
| [docs/code-convention.md](docs/code-convention.md) | Swift 코드 규칙과 테스트 규칙 |
| [docs/mvp.md](docs/mvp.md) | 1순위 기능의 구현 순서와 완료 기준 (팀 합의 전 제안) |
| [docs/git.md](docs/git.md) | 브랜치, 커밋, PR 규칙 |
| [docs/decisions/](docs/decisions/) | 중요한 결정과 그 이유 |
| [AGENTS.md](AGENTS.md) | AI 도구가 따르는 기준 |
