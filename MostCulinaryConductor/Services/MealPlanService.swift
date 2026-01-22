//
//  MealPlanService.swift
//  MostCulinaryConductor
//

import Foundation

class MealPlanService {
    static let shared = MealPlanService()
    
    private init() {}
    
    func generateMealPlan(startDate: Date, days: Int, dietaryPreference: MealPlan.DietaryPreference, recipes: [Recipe]) -> MealPlan {
        let calendar = Calendar.current
        let endDate = calendar.date(byAdding: .day, value: days - 1, to: startDate) ?? startDate
        
        var meals: [DayMeal] = []
        
        for dayOffset in 0..<days {
            guard let currentDate = calendar.date(byAdding: .day, value: dayOffset, to: startDate) else { continue }
            
            let breakfastRecipes = recipes.filter { $0.category == .breakfast }
            let lunchRecipes = recipes.filter { $0.category == .lunch }
            let dinnerRecipes = recipes.filter { $0.category == .dinner }
            let snackRecipes = recipes.filter { $0.category == .snack }
            
            let dayMeal = DayMeal(
                date: currentDate,
                breakfast: breakfastRecipes.randomElement(),
                lunch: lunchRecipes.randomElement(),
                dinner: dinnerRecipes.randomElement(),
                snacks: Array(snackRecipes.shuffled().prefix(1))
            )
            
            meals.append(dayMeal)
        }
        
        return MealPlan(
            name: "Weekly Meal Plan",
            startDate: startDate,
            endDate: endDate,
            meals: meals,
            dietaryPreference: dietaryPreference
        )
    }
    
    func saveMealPlan(_ mealPlan: MealPlan) {
        var savedPlans = loadMealPlans()
        savedPlans.append(mealPlan)
        
        if let encoded = try? JSONEncoder().encode(savedPlans) {
            UserDefaults.standard.set(encoded, forKey: "savedMealPlans")
        }
    }
    
    func loadMealPlans() -> [MealPlan] {
        guard let data = UserDefaults.standard.data(forKey: "savedMealPlans"),
              let plans = try? JSONDecoder().decode([MealPlan].self, from: data) else {
            return []
        }
        return plans
    }
    
    func deleteMealPlan(_ mealPlan: MealPlan) {
        var savedPlans = loadMealPlans()
        savedPlans.removeAll { $0.id == mealPlan.id }
        
        if let encoded = try? JSONEncoder().encode(savedPlans) {
            UserDefaults.standard.set(encoded, forKey: "savedMealPlans")
        }
    }
    
    func updateMealPlan(_ mealPlan: MealPlan) {
        var savedPlans = loadMealPlans()
        if let index = savedPlans.firstIndex(where: { $0.id == mealPlan.id }) {
            savedPlans[index] = mealPlan
            
            if let encoded = try? JSONEncoder().encode(savedPlans) {
                UserDefaults.standard.set(encoded, forKey: "savedMealPlans")
            }
        }
    }
}
