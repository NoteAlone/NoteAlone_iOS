# 네트워크에 Alamofire를 쓴다

- 상태: 채택
- 날짜: 2026-12-29
- 결정한 사람: 주희 (2026-12-29에 iOS 팀원과 합의)

## 결정할 문제

서버를 연결하기 전에 네트워크 요청을 `URLSession`으로 직접 만들지, 라이브러리를 쓸지 정해야 했다.

## 결정과 근거

`URLSession` 대신 Alamofire를 쓴다.

주희가 밝힌 이유:

- 기존에 팀원과 사용해 보았다.
- 사용성 측면에서 아키텍처를 분리하기에 용이하다.

## 고려한 대안

(AI가 제안한 내용)

`URLSession`: 외부 의존성이 없고 async/await를 바로 쓸 수 있다. 대신 상태 코드 확인, 재시도, 토큰 갱신 같은 공통 처리를 직접 만들어야 한다.

## 영향 범위

(AI가 제안한 내용)

- `Core/Network/`에서만 Alamofire를 import한다. DataSource는 `APIClient`를 부른다.
- `AFError`는 `APIClient`에서 공통 오류로 바꾼다. Domain과 Features는 Alamofire를 모른다.
- 대화와 일기는 민감한 기록이므로 요청과 응답 본문을 로그로 남기지 않는다.

## 재검토 조건

(AI가 제안한 내용)

- Alamofire가 앱의 최소 iOS 버전이나 Swift 버전을 지원하지 않게 될 때
- 실제로 쓰는 기능이 단순한 요청뿐이라 의존성을 둘 이유가 없을 때
