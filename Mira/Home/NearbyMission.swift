//
//  NearbyMission.swift
//  Mira
//
//  Created by Gonzalo Olvera on 25/12/26.
//

import Foundation

struct NearbyMission: Identifiable {
    let id: String
    let title: String
    let category: String
    let distance: String
    let difficulty: String
    let imageName: String
    
    static let samples = [
            NearbyMission(id: "reflections", title: "Reflejos en la ciudad", category: "Reflejos",
                          distance: "300 m", difficulty: "Fácil", imageName: "interest_reflections"),
            NearbyMission(id: "colors", title: "Colores locales", category: "Color",
                          distance: "750 m", difficulty: "Fácil", imageName: "interest_colors"),
            NearbyMission(id: "composition", title: "Detalles ocultos", category: "Composición",
                          distance: "1.2 km", difficulty: "Medio", imageName: "interest_composition")
        ]
}
