//
//  HabitListViewModel.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 02/12/26.
//

import Foundation
import Observation

@Observable
class HabitListViewModel {
    var habitList: [Habit] {
        didSet {
            if let encoded = try? JSONEncoder().encode(habitList) {
                UserDefaults.standard.set(encoded, forKey: "habits")
            }
        }
    }
    
    init() {
        if let savedHabits = UserDefaults.standard.data(forKey: "habits") {
            if let decodedHabits = try? JSONDecoder().decode([Habit].self, from: savedHabits) {
              habitList = decodedHabits
                return
            }
        }
        habitList = []
    }
    
    func addHabit(_ habit: Habit) {
        habitList.append(habit)
    }
    
}
