//
//  FoodCalorieEstimator.swift
//  FoundationalCalories
//
//  Created by Atil Samancioglu on 15.11.2025.
//

import Foundation
import FoundationModels

@Observable
class FoodCalorieEstimator {
    private let session = LanguageModelSession()
    
    func estimateCalories(for meal: Meal) async throws -> CalorieInfo {
        let prompt = "Calculate the approximate calories count for meal with name \(meal.name)"
        let response = try await session.respond(to: prompt, generating: CalorieInfo.self)
        
        return response.content
    }
}

