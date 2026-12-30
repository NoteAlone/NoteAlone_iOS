//
//  CounselorTabRootView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct CounselorTabRootView: View {
    let tab: CounselorTab
    let router: Router<CounselorRoute>
    let onLogout: () -> Void

    var body: some View {
        switch tab {
        case .reservation:
            PlaceholderView(title: "예약 목록 (11-2)") {
                Button("예약 카드") { router.push(.reservationDetail(counselingID: "sample")) }
            }
        case .availableTime:
            PlaceholderView(title: "가능한 시간 (11-3)") {}
        case .profile:
            PlaceholderView(title: "내 소개 (11-5)") {
                Button("로그아웃") { onLogout() }
            }
        }
    }
}
