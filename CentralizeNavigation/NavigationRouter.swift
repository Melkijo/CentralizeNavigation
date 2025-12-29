//
//  NavigationRouter.swift
//  CentralizeNavigation
//
//  Created by Melki Jonathan Andara on 29/12/25.
//
import SwiftUI
import Combine

enum Route: Hashable {
    case first
    case second
    case third
}

class NavigationRouter: ObservableObject {
    @Published var path: [Route] = []

    func push(_ route: Route) {
        path.append(route)
    }

    func popToRoot() {
        path.removeAll()
    }

    func pop(_ count: Int) {
        path.removeLast(count)
    }

    func popLast() {
        path.removeLast()
    }
}
