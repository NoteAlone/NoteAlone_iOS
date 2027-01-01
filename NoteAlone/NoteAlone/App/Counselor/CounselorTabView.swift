//
//  CounselorTabView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct CounselorTabView: View {
    @State private var reservationRouter = Router<CounselorRoute>()
    @State private var availableTimeRouter = Router<CounselorRoute>()
    @State private var profileRouter = Router<CounselorRoute>()

    let onLogout: () -> Void

    var body: some View {
        TabView {
            ForEach(CounselorTab.allCases, id: \.self) { tab in
                navigationStack(for: tab)
                    .tabItem { Label(tab.title, systemImage: tab.systemImage) }
            }
        }
    }

    private func navigationStack(for tab: CounselorTab) -> some View {
        @Bindable var router = router(for: tab)

        return NavigationStack(path: $router.path) {
            CounselorTabRootView(
                tab: tab,
                router: router,
                onLogout: onLogout,
            )
            .navigationDestination(for: CounselorRoute.self) { route in
                CounselorRouteView(route: route, router: router)
            }
        }
    }

    private func router(for tab: CounselorTab) -> Router<CounselorRoute> {
        switch tab {
        case .reservation: reservationRouter
        case .availableTime: availableTimeRouter
        case .profile: profileRouter
        }
    }
}
