//
//  AddMealView.swift
//  FoundationalCalories
//
//  Created by Atil Samancioglu on 15.11.2025.
//

import SwiftUI

struct AddMealView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var foodName = ""
    @State private var isLoading = false
    @State private var errorMessage: String?
    
    let estimator = FoodCalorieEstimator()
    let onSave: (Meal) -> Void
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Food name", text: $foodName)
                } header: {
                    Text("What did you eat?")
                }
                
                if let errorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("Add Meal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        generateNutritionalInformation()
                    }
                    .disabled(foodName.isEmpty || isLoading)
                }
            }
            .overlay {
                if isLoading {
                    ZStack {
                        Color.black.opacity(0.3)
                            .ignoresSafeArea()
                        
                        VStack(spacing: 16) {
                            ProgressView()
                                .scaleEffect(1.5)
                            Text("Counting calories...")
                                .font(.headline)
                        }
                        .padding(32)
                        .background(.regularMaterial)
                        .cornerRadius(16)
                    }
                }
            }
        }
    }
    
    private func generateNutritionalInformation() {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                var meal = Meal(name: foodName)
                let nutritionalInfo = try await estimator.estimateCalories(for: meal)
                meal.nutritionalInformation = nutritionalInfo
                
                await MainActor.run {
                    onSave(meal)
                    dismiss()
                }
            } catch {
                await MainActor.run {
                    isLoading = false
                    errorMessage = "Failed to count calories: \(error.localizedDescription)"
                }
            }
        }
    }
}

#Preview {
    AddMealView { _ in }
}

