# NoteAlone_iOS
> 39 SOPT appjam Note Alone iOS

<br>

<img width="1920" height="640" alt="image" src="https://github.com/user-attachments/assets/4426f463-7437-499b-953b-f55bbd9d743d" />

### 혼자 담아둔 말이 상담실의 첫마디가 되도록. Note Alone.

*외로운 날 AI와 나눈 대화를 일기로 남기고, 내가 고른 문장을 상담사와 나눌 수 있는 마음 기록 앱*

<br> <br>

##  iOS Developer
| 최주희 | 허다연 |
| :---: | :---: |
| `iOS Lead`<br>`Developer` | `iOS Developer` |
| <img width="150" height="150" alt="image" src="https://github.com/user-attachments/assets/9ee721e6-c970-4a6a-89b1-703a98268949" /> | <img width="150" height="150" alt="image" src="https://github.com/user-attachments/assets/5c9c1d0f-9351-4f1b-b670-e0e95724cead" /> |

<br>

## Libraries

| 라이브러리 | 용도 | 선택 이유 |
|---|---|---|
| Alamofire | 네트워크 | 팀원 모두 사용해 본 경험이 있고, 네트워크 계층을 분리하기 쉽습니다 |
| Kingfisher | 이미지 | URL 이미지를 불러오고 캐싱하는 처리를 직접 만들지 않아도 됩니다 |
| Lottie | 애니메이션 | 디자이너가 만든 애니메이션을 JSON 파일로 받아 그대로 재생할 수 있습니다 |
| SwiftLint | 코드 규칙 검사 | 빌드할 때 규칙에 어긋난 코드를 자동으로 찾아 줍니다 |

<br>

## Coding Convention

- **이름:** 타입은 UpperCamelCase, 함수와 변수는 lowerCamelCase로 씁니다. `VM`, `btn` 같은 약어는 풀어 씁니다.
- **Bool:** `is`, `has`, `can`, `should`로 시작합니다.
- **import:** 알파벳 순으로 정렬하고, 내장 프레임워크와 서드파티 사이를 한 줄 띄웁니다.
- **줄바꿈:** 들여쓰기는 4칸입니다. 한 줄이 100자를 넘거나 파라미터가 3개 이상이면 파라미터마다 줄을 바꿉니다.
- **클래스:** 상속하지 않으면 `final`을 붙입니다.
- **접근 제어:** 외부에서 쓰지 않는 프로퍼티와 함수는 `private`으로 둡니다.
- **옵셔널:** `!`, `as!`, `try!`를 쓰지 않습니다.
- **포맷:** 커밋하기 전에 `swiftformat .`을 실행합니다.

<br>

## Git Flow

| 브랜치 | 역할 |
|---|---|
| `main` | 심사에 내거나 시연할 버전 |
| `develop` | 다음 출시를 준비하는 기본 브랜치 |
| `유형/#이슈번호` | 작업 브랜치. `develop`에서 만듭니다 |

1. 이슈를 만듭니다.
2. 최신 `develop`에서 작업 브랜치를 만듭니다. 예: `feat/#12`
3. 작업하고 커밋합니다. 예: `[FEAT] #12 채팅 입력창 추가`
4. `develop`으로 PR을 올립니다.
5. 코드래빗 리뷰를 반영하고 팀원의 승인을 받습니다.
6. Squash and merge로 병합하고 작업 브랜치를 지웁니다.

<br>

## Foldering

MVVM + Clean Architecture를 기준으로 나눕니다.

```
NoteAlone/NoteAlone/
├── App/            # 진입점, DIContainer, 탭, Router
├── Features/       # 기능별 View와 ViewModel
├── Domain/         # Entity, Repository 프로토콜, UseCase
├── Data/           # DTO, Mapper, DataSource, Repository 구현, Mock
├── Core/           # Network, Auth, Speech
├── DesignSystem/   # 색상, 폰트, 공통 컴포넌트
└── Resources/      # 에셋
```

<br>

## 문서

| 문서 | 내용 |
|---|---|
| [docs/architecture.md](docs/architecture.md) | 폴더별 책임, 이름 규칙, 기준 코드 |
| [docs/code-convention.md](docs/code-convention.md) | Swift 코드 규칙과 테스트 규칙 |
| [docs/mvp.md](docs/mvp.md) | 1순위 기능의 구현 순서와 완료 기준 (팀 합의 전 제안) |
| [docs/git.md](docs/git.md) | 브랜치, 커밋, PR 규칙 |
| [docs/decisions/](docs/decisions/) | 중요한 결정과 그 이유 |
| [AGENTS.md](AGENTS.md) | AI 도구가 따르는 기준 |
