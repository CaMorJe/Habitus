//
//  AddHabitTimeHorizontalView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 28/11/26.
//

import SwiftUI

struct AddHabitTimeHorizontalView: View {
    @Binding var selectedTime: Habit.HabitTime
    
    var body: some View {
        HStack(spacing: 16) {
            ForEach(Habit.HabitTime.allCases) { time in
                VStack {
                    Button {
                        handleTimeTap(for: time)
                    } label: {
                        IconView(cardIconName: time.icon, cardDiameter: Constants.cardWidth, padding: Constants.cardPadding, shape: .init(RoundedRectangle(cornerRadius: Constants.radius, style: .continuous)), cardIconColorHex: "000000")
                            .overlay(
                                RoundedRectangle(cornerRadius: Constants.radius, style: .continuous)
                                    .strokeBorder(cardBackgroundColor(for: time, selectedItem: selectedTime), lineWidth: 4)
                            )
                    }
                    .buttonStyle(.plain)
                        
                    Text(time.rawValue)
                }
            }
        }
    }
    
    func handleTimeTap(for time: Habit.HabitTime) {
        selectedTime = time
    }
}

#Preview {
    @Previewable @State var startTime: Habit.HabitTime = .morning
    AddHabitTimeHorizontalView(selectedTime: $startTime)
}
