//
//  LevelOptionCard.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

struct LevelOptionCard: View {
    
    let level: PhotographyLevel
    let selected: Bool
    let onTap: () -> Void
    
    private var borderColor: Color {
        selected ? .miraHeroEnd : .miraMuted.opacity(0.25)
    }
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Image(level.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 76, height: 76)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(level.displayName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.miraInk)
                    Text(level.description)
                        .font(.system(size: 12))
                        .foregroundStyle(Color.miraMuted)
                }
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                
                ZStack {
                    Circle().fill(selected ? Color.miraHeroEnd : .clear)
                    Circle().stroke(borderColor, lineWidth: 1)
                    
                    if selected {
                        Text("✓").bold().foregroundStyle(.white)
                    }
                }
                .frame(width: 24, height: 24)
            }
            .padding(12)
            .background(selected ? Color.miraLime.opacity(0.2) : Color.miraCream)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .contentShape(RoundedRectangle(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(borderColor, lineWidth: selected ? 2 : 1)
            }
        }
        .buttonStyle(.plain)
    }
}

