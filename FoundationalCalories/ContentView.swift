//
//  ContentView.swift
//  FoundationalCalories
//
//  Created by Atil Samancioglu on 15.11.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var meals: [Meal] = []
    @State private var showingAddMeal = false
    
    var totalCalories: Int {
        var total = 0
        for meal in meals {
            if let calories = meal.calorieInfo?.calories {
                total += calories
            }
        }
        return total
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if meals.isEmpty {
                    ContentUnavailableView(
                        "No Meals Yet",
                        systemImage: "fork.knife",
                        description: Text("Add your first meal to start tracking calories")
                    )
                } else {
                    List {
                        Section {
                            ForEach(meals) { meal in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(meal.name)
                                            .font(.headline)
                                        
                                        if let calories = meal.calorieInfo?.calories {
                                            Text("\(calories) calories")
                                                .font(.subheadline)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                    
                                    Spacer()
                                    
                                    if let calories = meal.calorieInfo?.calories {
                                        Text("\(calories)")
                                            .font(.title3)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.blue)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                            .onDelete(perform: deleteMeal)
                        }
                        
                        Section {
                            HStack {
                                Text("Total Calories")
                                    .font(.headline)
                                Spacer()
                                Text("\(totalCalories)")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.green)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Calorie Tracker")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddMeal = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                
                if !meals.isEmpty {
                    ToolbarItem(placement: .topBarLeading) {
                        EditButton()
                    }
                }
            }
            .sheet(isPresented: $showingAddMeal) {
                AddMealView { meal in
                    meals.append(meal)
                }
            }
        }
    }
    
    private func deleteMeal(at offsets: IndexSet) {
        meals.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
