//
//  UserRouteView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct UserRouteView: View {
    let route: UserRoute
    let router: Router<UserRoute>
    let tabRouter: UserTabRouter
    let onLogout: () -> Void

    var body: some View {
        switch route {
        case .diaryDraft:
            PlaceholderView(title: "일기 초안 (3-1, 3-2)") {
                Button("일기 저장") { router.popToRoot() }
            }
        case .diaryWriting:
            PlaceholderView(title: "직접 쓰기 (3-2)") {
                Button("일기 저장") { router.popToRoot() }
            }
        case .continuedChat:
            PlaceholderView(title: "더 이야기하기 (3-3)") {
                Button("일기에 더하기") { router.push(.diaryDraft) }
            }
        case .calendar:
            PlaceholderView(title: "캘린더 (4-1)") {
                Button("일기 카드") { router.push(.diaryDetail(diaryID: "sample")) }
                Button("상담 카드") { router.push(.counselingDetail(counselingID: "sample")) }
                Button("대화하러 가기") { tabRouter.showChat() }
            }
        case let .diaryDetail(diaryID):
            PlaceholderView(title: "일기 상세 (4-2)") {
                Button("AI와 나눈 대화 보기") {
                    router.push(.diaryConversation(diaryID: diaryID))
                }
            }
        case .diaryConversation:
            PlaceholderView(title: "AI와 나눈 대화 (4-2)") {}
        case let .counselorDetail(counselorID):
            PlaceholderView(title: "상담사 소개 (6-2)") {
                Button("예약하기") { router.push(.reservation(counselorID: counselorID)) }
            }
        case .reservation:
            PlaceholderView(title: "예약 (6-3)") {
                Button("상담 관리 보기") { tabRouter.showCounselingListAfterReservation() }
            }
        case .counselingList:
            PlaceholderView(title: "상담 관리 (7-1)") {
                Button("상담 카드") { router.push(.counselingDetail(counselingID: "sample")) }
            }
        case let .counselingDetail(counselingID):
            PlaceholderView(title: "상담 상세 (7-3)") {
                Button("자료 고르기") {
                    router.push(.materialSelection(counselingID: counselingID))
                }
                Button("미리보기") {
                    router.push(.materialPreview(counselingID: counselingID))
                }
            }
        case let .materialSelection(counselingID):
            PlaceholderView(title: "자료 고르기 (8-1)") {
                Button("미리보기") {
                    router.push(.materialPreview(counselingID: counselingID))
                }
            }
        case .materialPreview:
            PlaceholderView(title: "미리보기 (8-2)") {}
        case .accountSettings:
            PlaceholderView(title: "계정 관리 (10-3)") {
                Button("로그아웃") { onLogout() }
                Button("탈퇴") { router.push(.withdrawal) }
            }
        case .withdrawal:
            PlaceholderView(title: "탈퇴 (10-3)") {
                Button("탈퇴 마치기") { onLogout() }
            }
        }
    }
}
