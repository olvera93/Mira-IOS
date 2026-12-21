//
//  OnboardingLevelStep.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

struct OnboardingLevelStep: View {
    @Binding var level: PhotographyLevel
    @Binding var dailyMinutes: Int
    let onBack: () -> Void
    let onComplete: () -> Void

    private let minuteOptions = [5, 10, 15, 20, 30]
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 3)

    var body: some View {
        VStack(spacing: 8) {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    OnboardingHeader(step: 3)

                    Text("Define tu aventura")
                        .font(.system(size: 28))
                        .foregroundStyle(Color.miraInk)
                    Text("Adaptaremos los retos a tu experiencia y al tiempo que tengas.")
                        .foregroundStyle(Color.miraMuted)

                    sectionTitle("¿Cuál es tu nivel?")
                    ForEach(PhotographyLevel.allCases) { option in
                        LevelOptionCard(
                            level: option,
                            selected: level == option,
                            onTap: { level = option }
                        )
                    }

                    sectionTitle("¿Cuánto tiempo tienes al día?")
                    LazyVGrid(columns: columns, spacing: 8) {
                        ForEach(minuteOptions, id: \.self) { minutes in
                            minuteChip(minutes)
                        }
                    }
                }
                .padding(24)
            }

            VStack(spacing: 8) {
                Button(action: onBack) {
                    Text("Atrás")
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .contentShape(Capsule())
                        .overlay(Capsule().stroke(Color.miraMuted.opacity(0.5)))
                        .foregroundStyle(Color.miraInk)
                }
                Button(action: onComplete) {
                    Text("Crear mi primer reto")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(Color.miraLime)
                        .foregroundStyle(Color.miraInk)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 8)
        }
        .background(Color.miraCream)
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 16, weight: .medium))
            .foregroundStyle(Color.miraInk)
    }

    private func minuteChip(_ minutes: Int) -> some View {
        let isSelected = dailyMinutes == minutes
        return Button {
            dailyMinutes = minutes
        } label: {
            Text("\(minutes) min")
                .font(.system(size: 14, weight: .medium))
                .frame(maxWidth: .infinity, minHeight: 36)
                .background(isSelected ? Color.miraLime : Color.miraCream)
                .foregroundStyle(Color.miraInk)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.miraMuted.opacity(isSelected ? 0 : 0.5))
                }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable @State var level: PhotographyLevel = .beginner
    @Previewable @State var minutes = 10
    OnboardingLevelStep(level: $level, dailyMinutes: $minutes, onBack: {}, onComplete: {})
}
