//
//  ContentView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 10/11/26.
//

import SwiftUI

struct ContentView: View {
    @State var habits = HabitListViewModel()
    @State private var isShowingAddHabitsScreen: Bool = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                ForEach(habits.habitList) { habit in
                    CardView(cardName: habit.name, cardIconColor: habit.color, cardIconName: habit.iconName)
                }
            }
            .navigationTitle("Habitus")
            .navigationDestination(isPresented: $isShowingAddHabitsScreen) {
                AddHabitView()
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        goToAddHabitsScreen()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }

                }
            }
        }
        .padding()
    }
    
    func goToAddHabitsScreen() {
        isShowingAddHabitsScreen = true
    }
}





#Preview {
    ContentView()
}
