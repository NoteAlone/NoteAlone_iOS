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
    let container: DIContainer

    var body: some View {
        switch tab {
        case .diary:
            ChatView(
                viewModel: container.makeChatViewModel(),
                onCalendarTap: { router.push(.calendar) },
                onOrganizeDiaryTap: { router.push(.diaryDraft) },
                onWriteDiaryTap: { router.push(.diaryWriting) },
            )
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
