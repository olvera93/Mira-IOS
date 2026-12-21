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
        if store.preferences.hasCompletedOnboarding {
            VStack(spacing: 16) {
                Text("Aquí irá Inicio")
                    .font(.title.bold())
                Text("Nivel: \(store.preferences.level.displayName)")
                Text("Minutos al día: \(store.preferences.dailyMinutes)")
                Text("Intereses: \(store.preferences.selectedInterests.count)")

                // Solo para pruebas, lo quitaremos después.
                Button("Repetir onboarding") {
                    store.save(UserPreferences())
                }
            }
        } else {
            OnboardingView(onComplete: { store.save($0) })
        }
    }
}

#Preview {
    ContentView()
}
