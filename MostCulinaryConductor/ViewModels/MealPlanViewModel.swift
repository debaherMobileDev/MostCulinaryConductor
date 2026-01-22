//
//  MealPlanViewModel.swift
//  MostCulinaryConductor
//

import Foundation
import Combine

class MealPlanViewModel: ObservableObject {
    @Published var mealPlans: [MealPlan] = []
    @Published var currentMealPlan: MealPlan?
    @Published var selectedDietaryPreference: MealPlan.DietaryPreference = .none
    @Published var startDate: Date = Date()
    @Published var numberOfDays: Int = 7
    
    private let mealPlanService = MealPlanService.shared
    private let recipeService = RecipeService.shared
    
    init() {
        loadMealPlans()
    }
    
    func loadMealPlans() {
        mealPlans = mealPlanService.loadMealPlans()
    }
    
    func generateNewMealPlan() {
        let recipes = recipeService.fetchRecipes()
        let mealPlan = mealPlanService.generateMealPlan(
            startDate: startDate,
            days: numberOfDays,
            dietaryPreference: selectedDietaryPreference,
            recipes: recipes
        )
        
        currentMealPlan = mealPlan
        mealPlanService.saveMealPlan(mealPlan)
        loadMealPlans()
    }
    
    func saveMealPlan(_ mealPlan: MealPlan) {
        mealPlanService.saveMealPlan(mealPlan)
        loadMealPlans()
    }
    
    func deleteMealPlan(_ mealPlan: MealPlan) {
        mealPlanService.deleteMealPlan(mealPlan)
        loadMealPlans()
        
        if currentMealPlan?.id == mealPlan.id {
            currentMealPlan = nil
        }
    }
    
    func updateMealPlan(_ mealPlan: MealPlan) {
        mealPlanService.updateMealPlan(mealPlan)
        loadMealPlans()
        
        if currentMealPlan?.id == mealPlan.id {
            currentMealPlan = mealPlan
        }
    }
    
    func getTotalCaloriesForPlan(_ mealPlan: MealPlan) -> Int {
        return mealPlan.meals.reduce(0) { $0 + $1.totalCalories }
    }
    
    func getAverageCaloriesPerDay(_ mealPlan: MealPlan) -> Int {
        let total = getTotalCaloriesForPlan(mealPlan)
        return mealPlan.meals.isEmpty ? 0 : total / mealPlan.meals.count
    }
}
