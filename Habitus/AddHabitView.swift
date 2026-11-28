//
//  AddHabitView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 17/11/26.
//

import SwiftUI

struct AddHabitView: View {
    @State private var hours = 2
    @State private var minutes = 20
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    HabitGridView(habitList: Habit.mockHabits)
                    
                    PartitionView()
                    
                    HabitTimeHorizontalView()
                    
                    PartitionView()
                    
                    TimePicker(hour: $hours, minutes: $minutes)
                        .padding(15)
                        .background(.ultraThinMaterial, in: .rect(cornerRadius: 24))
                        .padding(.horizontal, 20)
                    
                    Spacer()
                }
            }
            .navigationTitle("Add habit")
        }
        .padding()
    }
}


struct HabitGridView: View {
    let habitList: [Habit]
    @State private var selectedHabit: UUID? = nil
    
    private let columns = [
        GridItem(.adaptive(minimum: 90), spacing: 16)
    ]
    
    var body: some View {
        Section("Choose the kind of habit you want to add") {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(habitList) { habit in
                    VStack {
                        Button {
                            handleCardTap(for: habit)
                        } label: {
                            VStack {
                                habit.icon
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 35, height: 35)
                                    .foregroundStyle(habit.color)
                                    .padding(25)
                                    .background(.ultraThinMaterial, in: Circle())
                                    .overlay (
                                        Circle()
                                            .strokeBorder(cardBackgroundColor(for: habit), lineWidth: 4)
                                    )
  
                                
                                Text(habit.name)
                                    .font(.headline.bold())
                                    .foregroundStyle(.black)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.vertical, 8)
            }
        }
    }
    
    func cardBackgroundColor(for habit: Habit) -> Color {
        guard selectedHabit == habit.id else {
            return .white
        }
        return .green
    }
    
    func handleCardTap(for habit: Habit) {
        selectedHabit = habit.id
    }
}

struct HabitTimeHorizontalView: View {
    enum HabitTime: String, CaseIterable, Identifiable {
        case morning = "Morning"
        case afternoon = "Afternoon"
        case evening = "Evening"
        
        var id: Self { self }
        var icon: Image {
            switch self {
            case .morning:
                return Image(systemName: "sun.haze")
            case .afternoon:
                return Image(systemName: "sun.horizon")
            case .evening:
                return Image(systemName: "moon")
            }
        }
    }
    
    var body: some View {
        Section("Time of day") {
            HStack(spacing: 45) {
                ForEach(HabitTime.allCases) { time in
                    VStack {
                        Button {
                            
                        } label: {
                            time.icon
                                .resizable()
                                .scaledToFit()
                                .frame(width: 35, height: 35)
                                .foregroundStyle(.black)
                                .padding(25)
                                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        
                        Text(time.rawValue)
                    }
                }
            }
        }
    }
}


#Preview {
    AddHabitView()
}
