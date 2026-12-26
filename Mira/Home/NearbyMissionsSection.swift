//
//  NearbyMissionsSection.swift
//  Mira
//
//  Created by Gonzalo Olvera on 25/12/26.
//

import SwiftUI

struct NearbyMissionsSection: View {
    let missions: [NearbyMission]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Misiones cerca de ti")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color.miraTextPrimary)
                Spacer()
                Button("Ver todas") { }
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.miraLime)
            }

            ScrollView(.horizontal) {
                LazyHStack(spacing: 12) {
                    ForEach(missions) { mission in
                        card(mission)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }

    private func card(_ mission: NearbyMission) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Image(mission.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 170, height: 112)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            Text(mission.title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Color.miraTextPrimary)
            Text("\(mission.distance) · \(mission.difficulty)")
                .font(.system(size: 12))
                .foregroundStyle(Color.miraTextPrimary)
            Text(mission.category.uppercased())
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Color.miraLime)
        }
        .padding(10)
        .background(Color.miraNightSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}
