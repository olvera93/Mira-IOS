//
//  ChallengeProgress.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import Foundation

let challengeTotalDays = 7

struct ChallengeProgress {
    var completedDays: Set<Int> = []
    var photoPaths: [Int: String] = [:]
    
    var completedCount: Int {
            completedDays.filter { (1...challengeTotalDays).contains($0) }.count
        }
    
    // First day without completed
    var currentDay: Int {
        (1...challengeTotalDays).first {
            !completedDays.contains($0)
        } ?? challengeTotalDays
    }
    
    var isChallengeCompleted: Bool {
            completedCount == challengeTotalDays
        }

        func isDayCompleted(_ day: Int) -> Bool {
            completedDays.contains(day)
        }
}
