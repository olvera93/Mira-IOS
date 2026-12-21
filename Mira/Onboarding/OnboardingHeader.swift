//
//  OnboardingHeader.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import SwiftUI

struct OnboardingHeader: View {
    
    let step: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Mira.")
                .font(.system(size:32, weight: .heavy))
                .kerning(-1)
                .foregroundStyle(Color.miraInk)
            
            Text("PASO \(step) DE 3")
                .font(.system(size: 12, weight: .semibold))
                .kerning(1.2)
                .foregroundStyle(Color.miraMuted)
            
        }
    }
}

#Preview {
    OnboardingHeader(step: 2)
}
