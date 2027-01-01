# 코드 규칙

Swift 코드를 쓸 때 지키는 규칙이다. 폴더와 계층의 책임, 계층별 타입 이름은 [architecture.md](architecture.md)에 있다.

- 상태: 확정 (2026-12-29 iOS 팀 합의). API 함수 이름만 아직 합의 전이다
- 확인일: 2026-12-29
- 여기에 없는 내용은 [StyleShare Swift Style Guide](https://github.com/StyleShare/swift-style-guide), [Swift API Design Guidelines](https://www.swift.org/documentation/api-design-guidelines/) 순서로 참고한다. 이 문서와 다르면 이 문서를 따른다.

## import

- 알파벳 순으로 정렬한다.
- 내장 프레임워크(퍼스트파티)를 먼저 쓰고, 한 줄 띄운 뒤 서드파티를 쓴다.
- 퍼스트파티와 서드파티가 섞이면 import가 두 개뿐이어도 한 줄 띄운다.
- `Domain/`에서는 `SwiftUI`와 서드파티를 import하지 않는다.

```swift
import Observation
import SwiftUI

import Kingfisher
import Lottie
```

## 이름

| 형식 | 쓰는 곳 |
|---|---|
| UpperCamelCase | 클래스, 구조체, enum, 프로토콜, 파일, 에셋 이름 |
| lowerCamelCase | 함수, 변수, 상수, enum의 case |

- 약어는 풀어 쓴다. `VM`, `img`, `btn` 대신 `ViewModel`, `image`, `button`으로 쓴다. ID, URL, DTO, API, DI만 허용한다.
- 이름이 ID나 URL로 시작하면 소문자(`idTextField`, `urlString`), 그 외에는 대문자(`userID`, `websiteURL`)로 쓴다. DTO는 항상 대문자다.
- Bool은 `is`, `has`, `can`, `should`로 시작한다. 예: `isLoading`, `hasNext`, `canSubmit`
- 프로토콜 이름에 `Protocol`을 붙이지 않는다. 구현체 앞에 `Default`나 `Mock`을 붙여 구분한다.
- `Service`라는 이름은 쓰지 않는다. 앱의 규칙은 UseCase, 데이터를 가져오는 약속은 Repository, 서버 호출은 DataSource가 맡는다.

## class와 프로토콜

- 상속하지 않는 클래스는 항상 `final`로 선언한다.
- 프로토콜 채택은 `extension`으로 구현하고, 프로토콜마다 `extension`을 나눈다.
- 예외로 SwiftUI의 `View`와 `App`, 구현할 메서드가 없는 `Identifiable`, `Equatable`, `Sendable`, `Codable` 등은 선언할 때 바로 붙인다.

```swift
struct DefaultChatRepository {
    private let remoteDataSource: ChatRemoteDataSource

    init(remoteDataSource: ChatRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }
}

// MARK: - ChatRepository

extension DefaultChatRepository: ChatRepository {
    func send(_ text: String) async throws -> ChatReply {
        let response = try await remoteDataSource.postMessage(ChatRequestDTO(text: text))
        return response.toDomain()
    }
}
```

## 들여쓰기와 개행

- 들여쓰기는 4칸이다. Xcode에서 `ctrl + i`로 정렬한다.
- 한 줄이 100자를 넘거나 파라미터가 3개 이상이면 파라미터마다 개행한다. Xcode에서 `ctrl + m`을 쓴다.

```swift
func reserve(
    counselorID: String,
    date: Date,
    memo: String,
) async throws -> Reservation
```

## 함수

| 종류 | 형식 | 예 |
|---|---|---|
| 유저의 행동을 받는 함수 (View) | 주어 + 동사 + 목적어. 목적어가 없으면 뺀다 | `sendButtonDidTap()`, `userDidSelectDate(_:)` |
| 일을 시키는 함수 (ViewModel, Repository) | 동사로 시작 | `send()`, `loadDiaries()` |
| UseCase의 공개 메서드 | `execute` 하나 | `execute(_:)` |

- Repository의 함수는 HTTP 메서드가 아니라 앱에서의 뜻으로 짓는다. 예: `send`, `save`, `reserve`

### API 함수 이름 (합의 전)

서버를 부르는 DataSource의 함수 이름은 합세 날 정한다. 아래는 규칙이 아니라 후보다. 이 문서의 `postMessage`도 예시다.

| HTTP | 동사 | 예 |
|---|---|---|
| GET | `fetch` | `fetchDiaries()` |
| POST | `post` (또는 `create`) | `postMessage(_:)` |
| PUT, PATCH | `update` | `updateDiary(_:)` |
| DELETE | `delete` | `deleteDiary(id:)` |

## 주석

- 일반적이지 않은 함수는 반드시 설명을 남긴다. 설명은 코드가 아니라 PR의 `✨ 주요 코드 설명`에 쓴다.
- 파일 맨 위에는 Xcode가 만드는 주석(파일 이름, 타깃, `Created by`)을 남긴다. Xcode 밖에서 만든 파일에도 같은 형식으로 넣고, 파일 이름을 바꾸면 함께 고친다.
- 작업하면서 쓴 주석과 주석 처리한 코드는 올리기 전에 지운다.
- 그 밖에 코드에는 구역을 나누는 `// MARK: -`와 아직 정하지 않은 것을 표시하는 `// TODO(미결):`만 남긴다.

## 정리

- 필요 없는 공백과 빈 줄을 지운다.
- `Spacer()` 앞뒤, 프로퍼티와 View 사이는 한 줄 띄운다.
- modifier 순서를 한 번 정리하고 다시 본다. 순서에 따라 화면이 달라지므로 바꾼 뒤 확인한다.
- `#Preview`는 빼고 올린다.

## 파일 순서와 분리

| 파일 | 순서 |
|---|---|
| View | 프로퍼티 → `init` → `body` → 하위 View(`private var`) → `private func` |
| ViewModel | 공개 상태 → `private` 상태 → 의존성 → `init` → 공개 메서드 → `private` 메서드 |

- 그 화면 안에서만 쓰는 하위 View는 `private var xxxView: some View`로 나눈다.
- 다른 화면에서도 쓰거나 상태를 가지면 별도 `struct`로 나눈다.
- `body`가 길어지면(예: 40줄 이상) 위 기준에 따라 나눈다.
- 여러 기능에서 같이 쓰는 View는 `DesignSystem/`에 둔다.

## 접근 제어

- 외부에서 쓰지 않는 프로퍼티와 함수는 `private`이 기본이다.
- View의 `@State`, `@FocusState`는 항상 `private`이다.
- ViewModel에서 View가 읽기만 하는 값은 `private(set)`이다.
- ViewModel이 받은 UseCase, Repository가 받은 DataSource도 `private let`으로 둔다.

## 옵셔널

- 강제 언래핑(`!`), `as!`, `try!`를 쓰지 않는다. `guard let`으로 빠르게 빠져나온다.

## 테스트

- 단위 테스트는 `NoteAlone/NoteAloneTests/`에 Swift Testing으로 쓴다. 화면 테스트가 필요해지면 XCUITest를 쓴다.
- Repository를 대신할 때는 Spy를 쓴다. Spy는 정해 둔 결과를 돌려주면서 몇 번, 어떤 값으로 불렸는지 기록한다.
- Spy는 `NoteAloneTests/Spy/`에 두고 프로토콜 이름 앞에 `Spy`를 붙인다. 예: `SpyChatRepository`
- 두 번 일어나면 안 되는 동작(메시지 전송, 일기 저장, 상담 예약)에 먼저 쓴다.
- `Data/Mock/`의 Mock은 서버 없이 화면을 확인할 때만 쓴다.

Spy를 쓰는 이유: 결과만 보면 버튼을 연속으로 눌렀을 때 요청이 두 번 나갔는지 알 수 없다. 불린 횟수와 값을 남겨야 확인할 수 있다.

## 도구

- **SwiftFormat:** 사용한다. 커밋하기 전에 저장소 루트에서 `swiftformat .`을 실행한다. 설정은 `.swiftformat`에 있다. import 순서와 파라미터 3개 이상일 때의 개행은 고쳐 주지 않으므로 직접 맞춘다.
- **SwiftLint:** 사용한다. 설정은 `NoteAlone/.swiftlint.yml`에 있고 `NoteAlone` 타깃을 빌드할 때 실행된다.
