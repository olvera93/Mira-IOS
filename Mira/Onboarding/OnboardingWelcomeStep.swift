//
//  OnboardingWelcomeStep.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

struct OnboardingWelcomeStep: View {
    let onStart: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            OnboardingHeader(step: 1)

            heroCard

            Text("Tu ciudad tiene otra perspectiva.")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Color.miraInk)

            Text("Descubre rincones, completa retos y aprende fotografía mientras exploras.")
                .font(.system(size: 16))
                .foregroundStyle(Color.miraMuted)

            Spacer()

            Button(action: onStart) {
                Text("Empezar mi aventura")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .background(Color.miraLime)
                    .foregroundStyle(Color.miraInk)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color.miraCream)
    }

    // Panel visual principal
    private var heroCard: some View {
        Color.clear
            .frame(maxWidth: .infinity)
            .frame(height: 260)
            .overlay {
                Image("onboarding_city")
                    .resizable()
                    .scaledToFill()
            }
            .overlay {
                LinearGradient(
                    colors: [Color.miraHeroStart.opacity(0.65), Color.miraHeroEnd.opacity(0.55)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
            .overlay(alignment: .topLeading) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("RETO FOTOGRÁFICO · 7 DÍAS")
                        .font(.system(size: 11, weight: .medium))
                        .kerning(1.2)
                        .foregroundStyle(Color.miraLime)
                    Text("Mira lo que otros pasan por alto.")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.white)
                }
                .padding(20)
                .padding(.trailing, 60)
            }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("OBSERVA · ENCUENTRA · CAPTURA")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.white)
                    Text("Una nueva misión cada día.")
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.9))
                }
                .padding(20)
            }
            .clipShape(RoundedRectangle(cornerRadius: 28))
    }
}

#Preview {
    OnboardingWelcomeStep(onStart: {})
}
