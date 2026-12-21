//
//  Mission.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import Foundation

struct Mission: Identifiable {
    let id: String
        let dayNumber: Int
        let title: String
        let hook: String
        let instructions: String
        let technique: String
        let techniqueExplanation: String
        let practiceSteps: [String]
        let photoObjective: String
        let durationMinutes: Int
}


extension Mission {
    static let sample = Mission(
        id: "city-detail-01",
        dayNumber: 1,
        title: "Encuentra lo extraordinario",
        hook: "Fotografía algo cotidiano que casi nadie mira.",
        instructions: "Encuentra un detalle de tu ciudad y fotografíalo desde una perspectiva interesante.",
        technique: "Observación y selección del sujeto",
        techniqueExplanation: "La fotografía comienza antes de presionar el obturador.",
        practiceSteps: [
            "Observa tu entorno e identifica tres detalles que normalmente ignorarías.",
            "Acércate al que más llame tu atención.",
            "Prueba diferentes ángulos antes de tomar la foto."
        ],
        photoObjective: "Un detalle cotidiano que parezca extraordinario.",
        durationMinutes: 10
    )
}
