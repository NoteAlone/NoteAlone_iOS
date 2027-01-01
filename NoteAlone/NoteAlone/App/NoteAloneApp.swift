//
//  NoteAloneApp.swift
//  NoteAlone
//
//  Created by h2e on 12/27/26.
//

import SwiftUI

@main
struct NoteAloneApp: App {
    private let container = DIContainer()

    var body: some Scene {
        WindowGroup {
            RootView(container: container)
        }
    }
}
