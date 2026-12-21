//
//  OnboardingView.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

struct OnboardingView: View {
    
    let onComplete: (UserPreferences) -> Void
    
    @State private var step = 0
    @State private var preferences = UserPreferences()
    
    var body: some View {
        switch step {
        case 0:
            OnboardingWelcomeStep(onStart: { step = 1})
        
        case 1:
            OnboardingInterestsStep(selectedInterests: $preferences.selectedInterests, onBack: { step = 0 }, onNext: { step = 2 })
            
        default:
            OnboardingLevelStep(level: $preferences.level, dailyMinutes: $preferences.dailyMinutes, onBack: { step = 1 }, onComplete: finish)
        }
    }
    
    private func finish() {
        preferences.hasCompletedOnboarding = true
        onComplete(preferences)
    }
    
}

#Preview {
    OnboardingView(onComplete: { _ in })
}
