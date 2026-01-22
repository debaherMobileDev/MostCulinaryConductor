//
//  MealPlan.swift
//  MostCulinaryConductor
//

import Foundation

struct MealPlan: Identifiable, Codable {
    let id: UUID
    var name: String
    var startDate: Date
    var endDate: Date
    var meals: [DayMeal]
    var dietaryPreference: DietaryPreference
    
    enum DietaryPreference: String, Codable, CaseIterable {
        case none = "No Preference"
        case vegetarian = "Vegetarian"
        case vegan = "Vegan"
        case glutenFree = "Gluten-Free"
        case keto = "Keto"
        case paleo = "Paleo"
    }
    
    init(id: UUID = UUID(), name: String, startDate: Date, endDate: Date, meals: [DayMeal], dietaryPreference: DietaryPreference) {
        self.id = id
        self.name = name
        self.startDate = startDate
        self.endDate = endDate
        self.meals = meals
        self.dietaryPreference = dietaryPreference
    }
}

struct DayMeal: Identifiable, Codable {
    let id: UUID
    let date: Date
    var breakfast: Recipe?
    var lunch: Recipe?
    var dinner: Recipe?
    var snacks: [Recipe]
    
    init(id: UUID = UUID(), date: Date, breakfast: Recipe? = nil, lunch: Recipe? = nil, dinner: Recipe? = nil, snacks: [Recipe] = []) {
        self.id = id
        self.date = date
        self.breakfast = breakfast
        self.lunch = lunch
        self.dinner = dinner
        self.snacks = snacks
    }
    
    var totalCalories: Int {
        var total = 0
        if let breakfast = breakfast { total += breakfast.calories }
        if let lunch = lunch { total += lunch.calories }
        if let dinner = dinner { total += dinner.calories }
        total += snacks.reduce(0) { $0 + $1.calories }
        return total
    }
}
