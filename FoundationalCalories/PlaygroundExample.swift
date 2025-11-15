//
//  PlaygroundExample.swift
//  FoundationalCalories
//
//  Created by Atil Samancioglu on 15.11.2025.
//
//  This file demonstrates the basic usage of Foundation Models
//  using the #Playground for testing without running the app

import Foundation
import FoundationModels
import Playgrounds

#Playground {
    // Create a basic session
    let session = LanguageModelSession()
    
    // Example 1: Simple text response
    // let result = try await session.respond(to: "Give me the top three largest countries in the world")
    // print(result.content)
    
    // Example 2: Calorie estimation with structured output
    let prompt = "Calculate the approximate calories count for meal with name banana"
    let result = try await session.respond(to: prompt, generating: NutritionalInformation.self)
    
    print("Calories: \(result.content.calories)")
}

