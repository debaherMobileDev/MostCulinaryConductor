//
//  Recipe.swift
//  MostCulinaryConductor
//

import Foundation

struct Recipe: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let description: String
    let imageName: String
    let cookTime: Int // in minutes
    let servings: Int
    let difficulty: Difficulty
    let category: Category
    let ingredients: [Ingredient]
    let instructions: [String]
    let calories: Int
    let tags: [String]
    var isFavorite: Bool
    
    enum Difficulty: String, Codable, CaseIterable {
        case easy = "Easy"
        case medium = "Medium"
        case hard = "Hard"
    }
    
    enum Category: String, Codable, CaseIterable {
        case breakfast = "Breakfast"
        case lunch = "Lunch"
        case dinner = "Dinner"
        case dessert = "Dessert"
        case snack = "Snack"
        case appetizer = "Appetizer"
    }
    
    init(id: UUID = UUID(), name: String, description: String, imageName: String, cookTime: Int, servings: Int, difficulty: Difficulty, category: Category, ingredients: [Ingredient], instructions: [String], calories: Int, tags: [String], isFavorite: Bool = false) {
        self.id = id
        self.name = name
        self.description = description
        self.imageName = imageName
        self.cookTime = cookTime
        self.servings = servings
        self.difficulty = difficulty
        self.category = category
        self.ingredients = ingredients
        self.instructions = instructions
        self.calories = calories
        self.tags = tags
        self.isFavorite = isFavorite
    }
}

struct Ingredient: Codable, Hashable, Identifiable {
    let id: UUID
    let name: String
    let amount: String
    
    init(id: UUID = UUID(), name: String, amount: String) {
        self.id = id
        self.name = name
        self.amount = amount
    }
}
