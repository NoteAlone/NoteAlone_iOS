//
//  UserTabView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct UserTabView: View {
    @State private var tabRouter = UserTabRouter()

    let container: DIContainer
    let onLogout: () -> Void

    var body: some View {
        TabView(selection: $tabRouter.selectedTab) {
            ForEach(UserTab.allCases, id: \.self) { tab in
                navigationStack(for: tab)
                    .tabItem { Label(tab.title, systemImage: tab.systemImage) }
                    .tag(tab)
            }
        }
    }

    private func navigationStack(for tab: UserTab) -> some View {
        @Bindable var router = tabRouter.router(for: tab)

        return NavigationStack(path: $router.path) {
            UserTabRootView(
                tab: tab,
                router: router,
                container: container,
            )
            .navigationDestination(for: UserRoute.self) { route in
                UserRouteView(
                    route: route,
                    router: router,
                    tabRouter: tabRouter,
                    onLogout: onLogout,
                )
            }
        }
    }
}
