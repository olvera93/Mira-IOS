//
//  OnboardingInterestsStep.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

struct OnboardingInterestsStep: View {
    @Binding var selectedInterests: Set<PhotographyInterest>
    let onBack: () -> Void
    let onNext: () -> Void

    private let columns = [GridItem(.flexible(), spacing: 12),
                           GridItem(.flexible(), spacing: 12)]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                OnboardingHeader(step: 2)

                Text("¿Qué te gustaría fotografiar?")
                    .font(.system(size: 28))
                    .foregroundStyle(Color.miraInk)
                Text("Elige los temas que te inspiren. Personalizaremos tus primeras misiones.")
                    .foregroundStyle(Color.miraMuted)

                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(PhotographyInterest.allCases) { interest in
                        SelectableOptionCard(
                            title: interest.displayName,
                            description: interest.description,
                            imageName: interest.imageName,
                            selected: selectedInterests.contains(interest),
                            onTap: { toggle(interest) }
                        )
                    }
                }

                HStack(spacing: 12) {
                    Button(action: onBack) {
                        Text("Atrás")
                            .frame(maxWidth: .infinity, minHeight: 48)
                            .overlay(Capsule().stroke(Color.miraMuted.opacity(0.5)))
                            .foregroundStyle(Color.miraInk)
                    }
                    Button(action: onNext) {
                        Text("Continuar")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity, minHeight: 48)
                            .background(Color.miraLime)
                            .foregroundStyle(Color.miraInk)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .disabled(selectedInterests.isEmpty)
                    .opacity(selectedInterests.isEmpty ? 0.4 : 1)
                }
            }
            .padding(24)
        }
        .background(Color.miraCream)
    }

    private func toggle(_ interest: PhotographyInterest) {
        if selectedInterests.contains(interest) {
            selectedInterests.remove(interest)
        } else {
            selectedInterests.insert(interest)
        }
    }
}

extension PhotographyInterest {
    var imageName: String {
        switch self {
        case .composition: "interest_composition"
        case .lightAndShadow: "interest_light_and_shadow"
        case .architecture: "interest_architecture"
        case .colors: "interest_colors"
        case .reflections: "interest_reflections"
        case .streetPhotography: "interest_street_photography"
        }
    }
}

#Preview {
    @Previewable @State var interests: Set<PhotographyInterest> = [.architecture]
    OnboardingInterestsStep(selectedInterests: $interests, onBack: {}, onNext: {})
}
