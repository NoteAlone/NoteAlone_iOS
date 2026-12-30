//
//  UserTabRootView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct UserTabRootView: View {
    let tab: UserTab
    let router: Router<UserRoute>

    var body: some View {
        switch tab {
        case .diary:
            PlaceholderView(title: "대화 (2-1)") {
                Button("일기로 정리하기") { router.push(.diaryDraft) }
                Button("직접 쓰기") { router.push(.diaryWriting) }
                Button("더 이야기하기") { router.push(.continuedChat) }
                Button("캘린더") { router.push(.calendar) }
            }
        case .report:
            // TODO(미결): 리포트 탭에 보여 줄 화면
            PlaceholderView(title: "리포트") {}
        case .counseling:
            PlaceholderView(title: "상담사 찾기 (6-1)") {
                Button("상담사 카드") { router.push(.counselorDetail(counselorID: "sample")) }
            }
        case .my:
            PlaceholderView(title: "My") {
                Button("상담 관리") { router.push(.counselingList) }
                Button("상담 카드") { router.push(.counselingDetail(counselingID: "sample")) }
                Button("계정 관리") { router.push(.accountSettings) }
            }
        }
    }
}
