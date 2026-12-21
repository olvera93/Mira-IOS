//
//  PhotographyInterest.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import Foundation

enum PhotographyInterest: String, CaseIterable, Identifiable, Codable {
    
    case composition, lightAndShadow, architecture, colors, reflections, streetPhotography
    
    var id: String {rawValue}
    var displayName: String {
        switch self {
        case .composition: "Composición"
        case .lightAndShadow: "Luz y sombras"
        case .architecture: "Arquitectura"
        case .colors: "Color"
        case .reflections: "Reflejos"
        case .streetPhotography: "Fotografía callejera"
        
        }
    }
    
    var description: String {
            switch self {
            case .composition: "Ordena los elementos y guía la mirada."
            case .lightAndShadow: "Descubre formas creadas por la luz."
            case .architecture: "Explora edificios, líneas y perspectivas."
            case .colors: "Juega con contrastes y tonos."
            case .reflections: "Busca escenas en charcos y ventanas."
            case .streetPhotography: "Cuenta historias de la vida urbana."
            }
        }
}

enum PhotographyLevel: String, CaseIterable, Identifiable, Codable {
    
    case beginner, hobbyist, advanced
    
    var id: String { rawValue }
    
    var displayName: String {
            switch self {
            case .beginner: "Principiante"
            case .hobbyist: "Aficionado"
            case .advanced: "Avanzado"
            }
        }

        var description: String {
            switch self {
            case .beginner: "Estoy empezando y quiero aprender desde cero."
            case .hobbyist: "Ya tomo fotos y quiero mejorar mi técnica."
            case .advanced: "Quiero experimentar con técnicas más complejas."
            }
        }
}

struct UserPreferences: Codable {
    var selectedInterests: Set<PhotographyInterest> = []
    var level: PhotographyLevel = .beginner
    var dailyMinutes: Int = 10
    var hasCompletedOnboarding: Bool = false
}

extension PhotographyLevel {
    var imageName: String {
        switch self {
        case .beginner: "level_beginner"
        case .hobbyist: "level_hobbyist"
        case .advanced: "level_advanced"
        }
    }
}


