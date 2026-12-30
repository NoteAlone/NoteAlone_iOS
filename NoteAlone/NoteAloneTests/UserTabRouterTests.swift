//
//  UserTabRouterTests.swift
//  NoteAloneTests
//
//  Created by h2e on 12/30/26.
//

@testable import NoteAlone
import Testing

@MainActor
struct UserTabRouterTests {
    @Test func `탭마다 스택이 따로 쌓인다`() {
        let tabRouter = UserTabRouter()

        tabRouter.router(for: .diary).push(.calendar)

        #expect(tabRouter.router(for: .diary).path == [.calendar])
        #expect(tabRouter.router(for: .my).path.isEmpty)
    }

    @Test func `예약을 마치면 My 탭의 상담 관리로 옮긴다`() {
        let tabRouter = UserTabRouter()
        let counselingRouter = tabRouter.router(for: .counseling)
        tabRouter.selectedTab = .counseling
        counselingRouter.push(.counselorDetail(counselorID: "sample"))
        counselingRouter.push(.reservation(counselorID: "sample"))

        tabRouter.showCounselingListAfterReservation()

        #expect(tabRouter.selectedTab == .my)
        #expect(tabRouter.router(for: .my).path == [.counselingList])
        #expect(counselingRouter.path.isEmpty)
    }

    @Test func `다른 탭의 캘린더에서도 일기 탭의 대화로 간다`() {
        let tabRouter = UserTabRouter()
        tabRouter.selectedTab = .my
        tabRouter.router(for: .diary).push(.calendar)

        tabRouter.showChat()

        #expect(tabRouter.selectedTab == .diary)
        #expect(tabRouter.router(for: .diary).path.isEmpty)
    }
}
