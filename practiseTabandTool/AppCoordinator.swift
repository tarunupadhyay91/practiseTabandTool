//
//  AppCoordinator.swift
//  practiseTabandTool
//

import SwiftUI
import Combine

enum AppRoute: Hashable {
    case song(index: Int)
}

@MainActor
final class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()

    func showSong(index: Int) {
        path.append(AppRoute.song(index: index))
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}

struct AppCoordinatorView: View {
    @StateObject private var coordinator = AppCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            SongListView(coordinator: coordinator)
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .song(let index):
                        SongDetailView(index: index)
                    }
                }
        }
    }
}
