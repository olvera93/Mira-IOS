//
//  HomeView.swift
//  Mira
//
//  Created by Gonzalo Olvera on 24/12/26.
//

import SwiftUI

struct HomeView: View {
    let mission: Mission
    let progress: ChallengeProgress
    let onMissionTap: () -> Void
    let onProfileTap: () -> Void

    @State private var selectedTab: HomeTab = .home

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 24) {
                    HomeHeader(userName: "Gonzalo", onProfileTap: onProfileTap)
                    WeeklyProgress(progress: progress)
                    FeaturedMissionCard(
                        mission: mission,
                        imageName: "onboarding_city",
                        onTap: onMissionTap
                    )
                    NearbyMissionsSection(missions: NearbyMission.samples)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
            }

            HomeBottomBar(selectedTab: $selectedTab, onCameraTap: { })
        }
        .background(Color.miraNightBackground)
    }
}

#Preview {
    HomeView(
            mission: .sample,
            progress: ChallengeProgress(completedDays: [1, 2]),
            onMissionTap: { },
            onProfileTap: { }
        )
}
