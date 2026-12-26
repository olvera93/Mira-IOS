//
//  MiraNavigation.swift
//  Mira
//
//  Created by Gonzalo Olvera on 25/12/26.
//

import SwiftUI

enum MiraRoute: Hashable {
    case missionDetail(day: Int)
}

struct MiraNavigation: View {
    let mission: Mission
    let progress: ChallengeProgress
    let onProfileTap: () -> Void

    @State private var path: [MiraRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            HomeView(
                mission: mission,
                progress: progress,
                onMissionTap: { path.append(.missionDetail(day: mission.dayNumber)) },
                onProfileTap: onProfileTap
            )
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: MiraRoute.self) { route in
                switch route {
                case .missionDetail(let day):
                    Text("Detalle del día \(day)")
                }
            }
        }
    }
}
