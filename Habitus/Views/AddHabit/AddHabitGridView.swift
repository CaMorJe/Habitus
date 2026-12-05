//
//  AddHabitNameAndIconGridView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 28/11/26.
//

import SwiftUI

struct AddHabitNameAndIconGridView: View {
    @Binding var habits: HabitListViewModel
    @Binding var name: String
    @Binding var iconName: String
    
    private let columns = [
        GridItem(.adaptive(minimum: 90), spacing: 16)
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(habits.habitList) { habit in
                VStack {
                    Button {
                        handleCardTap(name: habit.name, icon: habit.iconName)
                    } label: {
                        VStack {
                            IconView(cardIconName: Constants.meditationIconString, cardDiameter: Constants.cardWidth, padding: Constants.cardPadding, shape: .init(.circle), cardIconColorHex: "FF4245")
                                .overlay(
                                    Circle()
                                        .strokeBorder(cardBackgroundColor(for: habit, selectedId: habit.id), lineWidth: 4)
                                )
  
                            Text(habit.name)
                                .font(.headline.bold())
                                .foregroundStyle(.black)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    func handleCardTap(name: String, icon: String) {
        self.name = name
        self.iconName = icon
    }
}

#Preview {
    @Previewable @State var name = ""
    @Previewable @State var icon = ""
    @Previewable @State var habitList = HabitListViewModel()
    
    return AddHabitNameAndIconGridView(habits: $habitList ,name: $name, iconName: $icon)
}
