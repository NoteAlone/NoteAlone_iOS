# 1순위 구현 순서

앱잼 1순위 기능을 어떤 순서로 만들고, 어디까지 되면 끝인지 정리한 문서다. 화면의 동작과 문구는 옮겨 적지 않는다. 원본은 [화면설계서](https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=219-14967)다.

- 상태: **팀 합의 전 제안** (2026-12-29). 순서, 담당, 시기는 킥오프에서 정한다.
- 정해진 것: 1순위 범위와 일정 (2026-12-29 리드 회의)
- 모르는 것: 서버 일정과 API 형식. 그래서 모든 기능을 Mock으로 먼저 만든다.

## 순서와 완료 기준

0번은 한 명이 만들어 병합하고, 그다음 A와 B를 동시에 시작한다. C는 먼저 손이 비는 사람이 가져간다. B가 A보다 크므로 A 담당이 C를 먼저 맡는 것을 추천한다.

| 순서 | 만들 것 | 화면 | 완료 기준 (Mock) | 담당 |
|---|---|---|---|---|
| **0** | 뼈대: 첫 갈래, 탭, Router, `DIContainer` | 없음 | 로그인 전·유저·상담사 화면을 개발용으로 바꿔 볼 수 있다. 유저 탭 4개와 상담사 탭 3개가 열린다. 둘 다 받아서 빌드된다 | |
| **A1** | 글로 대화하기 | [2-1][s2] | 첫 인사가 나오고, 보낸 글에 답이 온다. 답을 받지 못하면 다시 보낼 수 있다. Mock이 위험 신호를 주면 109 안내가 나온다 | |
| **A2** | 일기 초안, 고치기, 저장 | [3-1, 3-2][s3], [3-3][s33] | 대화 → 초안 → 고치기 → 저장 → 오늘 일기까지 끊기지 않고 이어진다. 직접 쓰기도 저장된다. 실패해도 쓴 글이 남는다 | |
| **A3** | 이어 쓰기, 오늘 일기에 더하기 | [3-2][s3], [3-3][s33] | 앱을 껐다 켜도 쓰던 글이 남는다. 더한 초안은 저장해야 반영된다. 새벽 3시 59분과 4시에 날짜가 맞다 | |
| **A4** | 말로 입력하기 | [2-2][s2] | 말한 내용이 입력칸에 들어가고 자동으로 보내지 않는다. 마이크를 거부해도 글로 쓸 수 있다 | |
| **B1** | 상담사 찾기, 소개 | [6-1][s61], [6-2][s62] | 시간과 분야로 목록이 좁혀지고, 카드를 누르면 소개가 열린다 | |
| **B2** | 예약 | [6-3][s63] | 시간 → 일기 → 확인 → 완료가 이어진다. 일기 없이도 된다. 연속으로 눌러도 한 번만 예약된다. 필수 예외 7개가 보인다 | |
| **B3** | 내 상담, 상담 상세 | [7-1][s71], [7-3][s73] | 예약한 상담이 다가오는 상담에 나온다. 시작하고 50분이 지나면 지난 상담으로 바뀐다. 전화와 Zoom 안내가 구분된다 | |
| **B4** | 상담사에게 일기 보내기 | [8-1, 8-2][s8], [8-3][s83] | 고르기와 보내기가 구분된다. 읽기 전에는 취소되고, 읽은 뒤에는 취소되지 않는다 | |
| **B5** | 상담사: 예약, 받은 자료 | [11-2][s112], [11-4][s114] | 예약 상세에서 전화번호가 복사되고 Zoom 링크가 저장된다. 일기를 열면 그 자료만 읽음이 된다 | |
| **B6** | 상담사: 가능한 시간, 내 소개 | [11-3][s113], [11-5][s115] | 시간을 열고 닫아 저장된다. 예약된 시간은 닫히지 않는다. 소개를 고쳐 저장된다 | |
| **C1** | 로그인, 가입, 상담사 로그인 | [1-1][s11], [1-2][s12], [11-1][s111] | 처음 온 사람은 가입으로, 회원은 일기 탭으로, 상담사는 예약 목록으로 간다. 앱을 다시 열면 로그인이 유지된다 | |
| **C2** | 캘린더, 일기 상세 | [4-1, 4-2][s4], [일기 상세][s42] | 일기와 상담이 날짜에 표시되고 각 상세가 열린다. 뒤로 오면 보던 달과 날짜가 그대로다 | |
| **C3** | 로그아웃, 탈퇴 | [10-3][s103] | 끝나면 로그인 화면으로 가고 앞 사람의 화면이 남지 않는다. 예정된 상담이 있으면 탈퇴 대신 문의를 안내한다. 탈퇴하면 기기에 남은 쓰던 글도 지워진다 | |

**첫 대표 흐름은 A1 + A2다.** 여기까지 만들면 앱의 핵심을 직접 써 볼 수 있다. 써 보고 불편한 점을 정리한 뒤 다음으로 간다.

## 끝났다고 말하는 기준

기능마다 두 단계로 나눠 적는다. 표의 완료 기준은 첫 단계다.

1. **Mock 완료:** 아래를 모두 확인했다.
   - 표의 완료 기준을 시뮬레이터나 iPhone에서 직접 눌러 봤다. 빌드 성공만으로는 완료가 아니다.
   - 화면설계서의 "앱잼 필수 예외"와 「공통 규칙」(불러오기 실패, 저장·보내기 실패, 빈 화면)이 보인다.
   - [리뷰 순서](git.md#리뷰-순서)대로 코드래빗 리뷰를 반영하고, 상대방의 승인을 받아 `develop`에 병합했다.
2. **서버 연결 완료:** `DIContainer`에서 Mock을 실제 구현으로 바꾸고 같은 흐름을 다시 확인했다.

Mock은 `DEBUG`에서만 쓴다. 심사에 올리기 전에는 1순위 기능이 모두 2단계여야 한다.

## 먼저 맞출 것

두 사람이 같은 것을 쓰는 곳이다. 해당 작업을 시작하기 전에 Entity와 Repository 프로토콜만 먼저 만들어 병합하면 서로 기다리지 않는다.

| 같이 쓰는 것 | 쓰는 곳 | 언제까지 |
|---|---|---|
| 일기 (`Diary`)와 저장한 일기 목록 | A2, B2, B4, B5, C2 | A2와 B2 중 먼저 시작하는 쪽 |
| 상담 (예약 날짜, 상태, 방법) | B2, B3, B5, C2, C3 | B2 시작 전 |
| 문자 인증번호 입력 | 1-2, 11-1 | C1 안에서 한 번만 만든다 |

## 시기

| 기간 | 정해진 일정 | 화면설계서에 적힌 기능 주차 |
|---|---|---|
| 2주차 (~1/1) | | 로그인·가입, 대화, 말로 입력하기, 일기, 계정 관리 |
| 3주차 (1/2~1/8) | 완성도를 보고 심사 시도 시작 | 캘린더, 상담사 찾기·예약, 내 상담 |
| 4주차 (1/9~1/15) | 심사 시도 | 일기 보내기, 상담사용 화면 |
| 5주차 (1/16~1/22) | 시간이 남으면 TTS | |
| 1/23(토) | 데모데이 | |

- 1주 단위 날짜는 "3~4주차가 1/2~1/15"라는 공지에서 계산했다.
- 화면설계서대로면 2주차 기능을 1/1까지 끝내야 한다. 12/29에 시작하면 빠듯하므로, **1/1까지는 0번과 A1, B1을 시작하는 정도로 잡고 나머지 시기는 킥오프에서 다시 정하는 것**을 추천한다.
- 서버 연결 시기는 서버 팀의 답을 받은 뒤 적는다.

## 정해져야 끝낼 수 있는 것

만들기 시작하는 데는 문제가 없지만, 답이 있어야 마칠 수 있다.

| 기다리는 답 | 물어볼 곳 | 걸리는 작업 |
|---|---|---|
| API 형식과 일정 | 서버 | 모든 기능의 서버 연결 |
| 말을 글로 바꾸는 곳 (휴대폰/서버) | 서버 | A4 |
| 위험한 말의 기준 | 기획 | A1, A2의 109 안내 |
| 초안을 만들 만큼 이야기가 모였는지의 기준 | 기획 | A2 |
| [리포트] 탭에 보여 줄 화면 | 기획 | 0 (그 전에는 빈 화면) |
| 유료 Apple Developer 계정 | 리드 | C1의 Apple 로그인, 심사 |
| 고민 분야 목록 | 기획 | B1, B6 |
| 문의하기에 넣을 카카오톡 채널 주소 | 기획 | C3 |

## 마지막에 이어서 확인할 흐름

- **유저:** 가입 → 대화 → 초안 → 저장 → 캘린더에서 보기 → 상담사 찾기 → 일기를 골라 예약 → 상담 상세 → 로그아웃
- **상담사:** 로그인 → 시간 열기 → 들어온 예약 보기 → 받은 일기 읽기 → 전화번호 복사
- **둘 사이:** 상담사가 연 시간이 유저에게 보이고, 상담사가 읽은 일기가 유저에게 "읽음"으로 보인다. 서버 연결 뒤에만 확인할 수 있다.

[s11]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=227-14968
[s12]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=228-14967
[s2]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=219-15421
[s3]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=228-15288
[s33]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=228-15701
[s4]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=228-15875
[s42]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=228-16013
[s61]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=228-16725
[s62]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=228-17075
[s63]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=229-14967
[s71]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=229-15797
[s73]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=229-15957
[s8]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=229-16330
[s83]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=229-16550
[s103]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=231-14967
[s111]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=231-15276
[s112]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=231-15741
[s113]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=231-16140
[s114]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=231-16559
[s115]: https://www.figma.com/design/Oa4skciOD4OpAx7exRalBL/Wireframe?node-id=231-16719
