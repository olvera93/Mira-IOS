//
//  WeeklyProgress.swift
//  Mira
//
//  Created by Gonzalo Olvera on 24/12/26.
//

import SwiftUI

struct WeeklyProgress: View {
    let progress: ChallengeProgress

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("TU RETO DE \(challengeTotalDays) DÍAS")
                    .font(.system(size: 14, weight: .semibold))
                    .kerning(0.8)
                    .foregroundStyle(Color.miraTextPrimary)
                Spacer()
                Text(progress.isChallengeCompleted ? "COMPLETADO" : "DÍA \(progress.currentDay)")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(Color.miraLime)
            }

            HStack(spacing: 4) {
                ForEach(1...challengeTotalDays, id: \.self) { day in
                    dayItem(day)
                }
            }

            Text("\(progress.completedCount) de \(challengeTotalDays) misiones completadas")
                .font(.system(size: 12))
                .foregroundStyle(Color.miraTextSecondary)
        }
        .padding(16)
        .background(Color.miraNightSurface)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private func dayItem(_ day: Int) -> some View {
        let isCompleted = progress.isDayCompleted(day)
        let isActive = isCompleted || day == progress.currentDay

        return VStack(spacing: 6) {
            Text(isCompleted ? "✓" : "\(day)")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(isActive ? Color.miraInk : Color.miraTextSecondary)
                .frame(width: 32, height: 32)
                .background(isActive ? Color.miraLime : Color.miraNightCard)
                .clipShape(Circle())
            Text("Día \(day)")
                .font(.system(size: 9))
                .foregroundStyle(isActive ? Color.miraTextPrimary : Color.miraTextSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}
