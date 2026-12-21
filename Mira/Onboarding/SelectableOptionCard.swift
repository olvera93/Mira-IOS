//
//  SelectableOptionCard.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

import SwiftUI

struct SelectableOptionCard: View {
    let title: String
    let description: String
    let imageName: String
    let selected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Color.clear
                .frame(height: 150)
                .overlay {
                    Image(imageName).resizable().scaledToFill()
                }
                .overlay {
                    LinearGradient(colors: [.clear, .black.opacity(0.8)],
                                   startPoint: .top, endPoint: .bottom)
                }
                .overlay(alignment: .bottomLeading) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(title)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                        Text(description)
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.9))
                    }
                    .multilineTextAlignment(.leading)
                    .padding(12)
                }
                .overlay(alignment: .topTrailing) {
                    ZStack {
                        Circle().fill(selected ? Color.miraLime : .black.opacity(0.3))
                        if selected {
                            Text("✓").bold().foregroundStyle(Color.miraInk)
                        } else {
                            Circle().stroke(.white.opacity(0.9), lineWidth: 1)
                        }
                    }
                    .frame(width: 26, height: 26)
                    .padding(10)
                }
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .overlay {
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(selected ? Color.miraHeroEnd : Color.miraMuted.opacity(0.25),
                                lineWidth: selected ? 2 : 1)
                }
        }
        .buttonStyle(.plain)
    }
}
    
#Preview {
    SelectableOptionCard(title: "", description: "", imageName: "", selected: true, onTap: {})
}
