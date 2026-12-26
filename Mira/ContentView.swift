//
//  ContentView.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var store = PreferencesStore()

    var body: some View {
        ZStack {
            if store.preferences.hasCompletedOnboarding {
                MiraNavigation(
                    mission: .sample,
                    progress: ChallengeProgress(),
                    // Solo para pruebas: tocar el avatar repite el onboarding.
                    onProfileTap: { store.save(UserPreferences()) }
                )
                .preferredColorScheme(.dark)
            } else {
                OnboardingView(onComplete: { store.save($0) })
                    .preferredColorScheme(.light)
            }
        }
        .animation(.easeInOut, value: store.preferences.hasCompletedOnboarding)
    }
}

#Preview {
    ContentView()
}
