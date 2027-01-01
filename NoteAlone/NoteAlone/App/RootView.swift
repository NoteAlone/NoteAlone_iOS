//
//  RootView.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import SwiftUI

struct RootView: View {
    @State private var loginState: LoginState = .loggedOut

    let container: DIContainer

    var body: some View {
        switch loginState {
        case .loggedOut:
            loginView
        case .user:
            UserTabView(container: container, onLogout: { loginState = .loggedOut })
        case .counselor:
            CounselorTabView(onLogout: { loginState = .loggedOut })
        }
    }

    private var loginView: some View {
        PlaceholderView(title: "로그인 (1-1)") {
            #if DEBUG
                Button("유저로 보기") { loginState = .user }
                Button("상담사로 보기") { loginState = .counselor }
            #endif
        }
    }
}
