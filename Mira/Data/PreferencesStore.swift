//
//  PreferencesStore.swift
//  Mira
//
//  Created by Gonzalo Olvera on 21/12/26.
//

import Foundation
import Observation

@Observable
final class PreferencesStore {
    private static let key = "user_preferences"
    
    private(set) var preferences: UserPreferences
    
    init() {
        if let data = UserDefaults.standard.data(forKey: Self.key),
           let saved = try? JSONDecoder().decode(UserPreferences.self, from: data) {
            
            preferences = saved
        } else {
            preferences = UserPreferences()
        }
    }
    
    func save(_ newPreferences: UserPreferences) {
        preferences = newPreferences
        if let data = try? JSONEncoder().encode(newPreferences) {
            UserDefaults.standard.set(data, forKey: Self.key)
        }
    }
}
