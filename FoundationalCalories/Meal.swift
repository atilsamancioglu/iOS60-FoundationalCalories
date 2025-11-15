//
//  Meal.swift
//  FoundationalCalories
//
//  Created by Atil Samancioglu on 15.11.2025.
//

import Foundation
import FoundationModels

struct Meal: Identifiable {
    let id = UUID()
    let name: String
    var nutritionalInformation: NutritionalInformation?
}

@Generable
struct NutritionalInformation {
    @Guide(description: "The estimated calories of the food item")
    var calories: Int
}

