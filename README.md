# Foundational Calories

A SwiftUI app that demonstrates the Foundation Models framework by estimating food calories using on-device AI.

## Overview

This app teaches the fundamentals of Apple's Foundation Models framework through a practical calorie tracking application. Users can input foods they've eaten, and the app uses on-device AI to estimate the calorie content.

## System Requirements

- **Xcode**: 26 or above
- **macOS**: Tahoe (macOS 16) or above
- **Apple Intelligence**: Must be enabled on your device
- **Note**: If Apple Intelligence is not available in your country, this app will not function

## Key Concepts Covered

### 1. Foundation Models Session
- Creating a `LanguageModelSession` to communicate with the on-device AI model
- Understanding asynchronous operations with `async/await`

### 2. @Generable Macro
- Marking structs with `@Generable` to make them compatible with Foundation Models
- Generating structured responses instead of plain text
- Understanding limitations (only supports `Int`, `String`, arrays, and other `@Generable` types)

### 3. @Guide Macro
- Providing additional context to the AI model about property meanings
- Improving response accuracy with descriptive guides

### 4. @Playground Macro
- Testing Foundation Models code without running the full app
- Quick iteration and experimentation with prompts

## Project Structure

```
FoundationalCalories/
├── Meal.swift                    # Data models (@Generable structs)
├── FoodCalorieEstimator.swift    # AI session and calorie estimation logic
├── AddMealView.swift             # UI for adding new meals
├── ContentView.swift             # Main list view showing meals and total calories
├── PlaygroundExample.swift       # Example code for @Playground testing
└── FoundationalCaloriesApp.swift # App entry point
```

## Features

- ✅ Add meals by name
- ✅ On-device AI calorie estimation
- ✅ List view of all meals with individual calories
- ✅ Total calorie counter
- ✅ Delete meals with swipe gesture
- ✅ Loading indicator during AI processing
- ✅ Error handling for failed estimations

## How It Works

1. **User Input**: User enters a food name (e.g., "banana", "scrambled eggs", "burger")
2. **AI Processing**: The app sends a prompt to the Foundation Models session
3. **Structured Response**: The AI returns a `NutritionalInformation` struct with estimated calories
4. **Display**: The meal is added to the list with its calorie count

## Important Notes

### Model Limitations

- **Guard Rail Violations**: The AI model may reject certain prompts for safety reasons (even innocent foods like "banana" might trigger false positives in beta versions)
- **Non-Deterministic**: Responses may vary slightly between requests
- **Performance**: More complex models with many properties will be slower
- **Property Order Matters**: Properties at the top of `@Generable` structs are prioritized by the model

### Best Practices

1. **Keep Models Simple**: Only include properties you actually need
2. **Separate Concerns**: Split models into smaller, focused structs
3. **Handle Errors**: Always prepare for potential failures
4. **Validate Responses**: Check for optional values before using them

## Example Usage

```swift
// Create a session
let session = LanguageModelSession()

// Generate structured response
let response = try await session.generate(NutritionalInformation.self) {
    "Calculate the approximate calories count for meal with name \(mealName)"
}

// Access the structured data
let calories = response.content.calories
```

## Known Issues (Beta)

- Some food names may trigger guard rail violations incorrectly
- Response times can vary significantly
- The model may be overly strict with certain inputs

## Future Improvements

- Add more nutritional information (protein, carbs, fats)
- Support for meal portions and serving sizes
- Date-based meal tracking
- Export functionality
- Offline data persistence

## Learning Resources

This app is designed as a tutorial for understanding Foundation Models in Swift. It focuses on:
- Basic session configuration
- Using `@Generable` and `@Guide` macros
- Handling async AI operations
- Error handling with AI models
- Building practical AI-powered features

## License

This is an educational project for Udemy course content.

