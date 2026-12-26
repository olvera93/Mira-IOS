//
//  HomeBottomBar.swift
//  Mira
//
//  Created by Gonzalo Olvera on 25/12/26.
//

import SwiftUI

enum HomeTab {
    case home, explore, challenges, profile
}

struct HomeBottomBar: View {
    @Binding var selectedTab: HomeTab
    let onCameraTap: () -> Void

    var body: some View {
        HStack {
            item(.home, icon: "house", label: "Inicio")
            item(.explore, icon: "safari", label: "Explorar")

            Button(action: onCameraTap) {
                Image(systemName: "camera.fill")
                    .font(.system(size: 20))
                    .foregroundStyle(Color.miraInk)
                    .frame(width: 50, height: 50)
                    .background(Color.miraLime)
                    .clipShape(Circle())
            }
            .accessibilityLabel("Abrir cámara")
            .frame(maxWidth: .infinity)

            item(.challenges, icon: "heart", label: "Retos")
            item(.profile, icon: "person", label: "Perfil")
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 10)
        .background(Color.miraNightBackground)
    }

    private func item(_ tab: HomeTab, icon: String, label: String) -> some View {
        let isSelected = selectedTab == tab
        return Button {
            selectedTab = tab
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .frame(height: 24)
                Text(label)
                    .font(.system(size: 10, weight: isSelected ? .semibold : .regular))
            }
            .foregroundStyle(isSelected ? Color.miraLime : Color.miraTextSecondary)
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
    }
}
