//
//  Constants.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 28/11/26.
//

import Foundation
import SwiftUI

private var mockHabit1 = Habit(name: "Meditation", startTime: .morning, durationInMinutes: 30, startDate: Date.now, endDate: Date.now, frequency: 30, color: "blue", iconName: "figure.yoga")


struct Constants {
    static let addHabitsString = "Add habit"
    static let timeOfDayString = "Time of day"
    static let activityDuration = "Activity duration (hours/minutes)"
    
    // cards configurations
    static let radius: CGFloat = 24
    static let cardWidth: CGFloat = 35
    static let cardHeight: CGFloat = 35
    static let cardPadding: CGFloat = 35
    
    static let morningIconString = "sun.haze"
    static let afternoonIconString = "sun.horizon"
    static let eveningIconString = "moon"
    
    static let meditationIconString = "figure.mind.and.body"
    static let readIconString = "book.fill"
    static let exerciseIconString = "figure.yoga"
    
    static let mockHabits: [Habit] = [mockHabit1]
}
