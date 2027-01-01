//
//  UserTabRouter.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import Observation

@MainActor
@Observable
final class UserTabRouter {
    var selectedTab: UserTab = .diary

    private let diaryRouter = Router<UserRoute>()
    private let reportRouter = Router<UserRoute>()
    private let counselingRouter = Router<UserRoute>()
    private let myRouter = Router<UserRoute>()

    func router(for tab: UserTab) -> Router<UserRoute> {
        switch tab {
        case .diary: diaryRouter
        case .report: reportRouter
        case .counseling: counselingRouter
        case .my: myRouter
        }
    }

    func showChat() {
        diaryRouter.popToRoot()
        selectedTab = .diary
    }

    func showCounselingListAfterReservation() {
        counselingRouter.popToRoot()
        myRouter.path = [.counselingList]
        selectedTab = .my
    }
}
