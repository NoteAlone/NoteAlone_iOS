//
//  Router.swift
//  NoteAlone
//
//  Created by h2e on 12/30/26.
//

import Observation

@MainActor
@Observable
final class Router<Route: Hashable> {
    var path: [Route] = []

    func push(_ route: Route) {
        path.append(route)
    }

    func popToRoot() {
        path.removeAll()
    }
}
