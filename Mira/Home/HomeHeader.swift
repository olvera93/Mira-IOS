//
//  HomeHeader.swift
//  Mira
//
//  Created by Gonzalo Olvera on 24/12/26.
//

import SwiftUI

struct HomeHeader: View {
    
    let userName: String
    let onProfileTap: () -> Void
    
    var body: some View {
        
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hola, \(userName) 👋")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(Color.miraTextPrimary)
                
                Text("Tu ciudad, nuevas historias.")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.miraTextSecondary)
                
                Spacer()
                
                Button(action: onProfileTap) {
                    Text(userName.prefix(1).uppercased())
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(Color.miraTextPrimary)
                        .frame(width: 46, height: 46)
                        .background(Color.miraNightSurface)
                        .clipShape(Circle())
                }
            }
        }
    }
}
