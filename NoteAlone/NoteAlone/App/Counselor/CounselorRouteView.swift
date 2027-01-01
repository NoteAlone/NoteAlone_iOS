//
//  CounselorRouteView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct CounselorRouteView: View {
    let route: CounselorRoute
    let router: Router<CounselorRoute>

    var body: some View {
        switch route {
        case let .reservationDetail(counselingID):
            PlaceholderView(title: "예약 상세 (11-2)") {
                Button("받은 자료 보기") {
                    router.push(.receivedMaterials(counselingID: counselingID))
                }
            }
        case let .receivedMaterials(counselingID):
            PlaceholderView(title: "받은 자료 (11-4)") {
                Button("일기 카드") {
                    router.push(.receivedDiary(counselingID: counselingID, materialID: "sample"))
                }
            }
        case .receivedDiary:
            PlaceholderView(title: "받은 일기 (11-4)") {}
        }
    }
}
