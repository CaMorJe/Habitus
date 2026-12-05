//
//  Model.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 12/11/26.
//

import Foundation

struct Habit: Identifiable, Codable, Hashable {
    enum HabitTime: String, CaseIterable, Identifiable, Codable {
        var id: Self { self }
        case morning = "Morning"
        case afternoon = "Afternoon"
        case evening = "Evening"
        
        var icon: String {
            switch self {
            case .morning:
                return Constants.morningIconString
            case .afternoon:
                return Constants.afternoonIconString
            case .evening:
                return Constants.eveningIconString
            }
        }
    }
    
    var id = UUID()
    var name: String
    var startTime: HabitTime
    var durationInMinutes: Int
    var startDate: Date
    var endDate: Date
    private(set) var frequency: Int
    var color: String
    var iconName: String
    
    mutating func updateFrequency(to newFrequency: Int) {
        guard newFrequency > 0 else { return }
        self.frequency = newFrequency
    }
}

