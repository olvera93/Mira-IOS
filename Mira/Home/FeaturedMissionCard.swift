//
//  FeaturedMissionCard.swift
//  Mira
//
//  Created by Gonzalo Olvera on 24/12/26.
//

import SwiftUI

struct FeaturedMissionCard: View {
    let mission: Mission
    let imageName: String
    let onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Color.clear
                .frame(height: 190)
                .overlay {
                    Image(imageName).resizable().scaledToFill()
                }
                .clipped()
                .overlay(alignment: .topLeading) {
                    Text("MISIÓN DEL DÍA · \(mission.durationMinutes) MIN")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(Color.miraLime)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(Color.miraNightBackground.opacity(0.85))
                        .clipShape(Capsule())
                        .padding(14)
                }
            
            VStack(alignment: .leading, spacing: 10) {
                Text(mission.title)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(Color.miraTextPrimary)
                
                Text(mission.hook)
                    .font(.system(size: 14))
                    .foregroundStyle(Color.miraTextSecondary)
                
                Text(mission.technique.uppercased())
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.miraLime)
                
                Button(action: onTap) {
                    Text("Ver misión")
                        .font(.system(size: 14, weight: .bold))
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(Color.miraLime)
                        .foregroundStyle(Color.miraInk)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(16)
        }
        .background(Color.miraNightSurface)
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }
}
