//
//  AddHabitView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 17/11/26.
//

import SwiftUI

struct AddHabitView: View {
    @State var habits = HabitListViewModel()
    @State var hours = 2
    @State var minutes = 20
    @State var name = ""
    @State var iconName = ""
    var durationInMinutes: Int {
        return ((hours * 60) + minutes)
    }
    @State var startTime: Habit.HabitTime = .morning
    @State var startDate: Date = .now
    @State var endDate: Date = .now.addingTimeInterval(1000)
   
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                Section {
                    AddHabitNameAndIconGridView(habits: $habits,name: $name, iconName: $iconName)
                } header: {
                    SectionHeaderView(text: "Add Habit", alignment: .leading)
                }
                    
                Divider()
                    
                Section {
                    AddHabitTimeHorizontalView(selectedTime: $startTime)
                } header: {
                    SectionHeaderView(text: Constants.timeOfDayString, alignment: .leading)
                }
                    
                Divider()
                    
                Section {
                    TimePickerView(hour: $hours, minutes: $minutes)
                    .padding(.horizontal, 10)
                    .padding(.vertical, -37)
                    .background(.ultraThinMaterial, in: .rect(cornerRadius: Constants.radius))
                    .clipped()
                } header: {
                    SectionHeaderView(text: Constants.activityDuration, alignment: .leading)
                }
                    
                Divider()
                    
                Section {
                    DatePicker("Everyday", selection: $startDate, displayedComponents: .date)
                        .padding()
                        .background(.ultraThinMaterial, in: .capsule,)
                } header: {
                    SectionHeaderView(text: "Frequency", alignment: .leading)
                }
                .padding(.horizontal)
                
                Section {
                    DatePicker("30 days", selection: $startDate, displayedComponents: .date)
                        .padding()
                        .background(.ultraThinMaterial, in: .capsule,)
                } header: {
                    SectionHeaderView(text: "Duration", alignment: .leading)
                }
                .padding(.horizontal)
                
                Divider()
                
                Button(role: .confirm) {
                    addHabit(Habit(name: name, startTime: startTime, durationInMinutes: durationInMinutes, startDate: startDate, endDate: endDate, frequency: 30 , color: "FF0000", iconName: "book"))
                } label: {
                    Text("Add habit")
                }
                .buttonStyle(.bordered)
                .frame(width: .infinity, alignment: .trailing)
                
                Button(role: .destructive) {
                    deleteHabits()
                } label: {
                    Text("clear habit")
                }
                .buttonStyle(.bordered)
                .frame(width: .infinity, alignment: .trailing)

                Spacer()
            }
        }
    }
    
    func addHabit(_ habit: Habit) {
        habits.addHabit(habit)
    }
    
    func deleteHabits() {
        habits.habitList.removeAll()
    }
}

#Preview {
    AddHabitView()
}
