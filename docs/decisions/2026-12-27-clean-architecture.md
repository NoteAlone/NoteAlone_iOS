# 전체 Clean Architecture를 쓴다

- 상태: 채택
- 날짜: 2026-12-27
- 결정한 사람: 주희 (다른 iOS 팀원의 합의는 아직 확인되지 않음)

## 결정할 문제

기능을 만들기 전에 계층을 어디까지 나눌지 정해야 했다.

## 결정과 근거

View → ViewModel → UseCase → Repository로 나눈다.

이유: 추후 리팩토링이나 스프린트까지 이어질 때 유지보수가 쉽도록 하기 위해서이다.

## 고려한 대안

MVVM + Repository: 파일이 적고 빠르다. 대신 앱의 규칙이 ViewModel에 쌓이기 쉽다.

## 영향 범위

- `Features`, `Domain`, `Data` 폴더를 이 계층에 맞춰 나눈다.
- 데이터를 읽거나 바꾸는 동작마다 UseCase를 하나 둔다.
- 자세한 규칙은 [앱 구조](../architecture.md)를 따른다.

## 재검토 조건

한 줄짜리 UseCase가 대부분이고 개발 속도를 늦출 때
