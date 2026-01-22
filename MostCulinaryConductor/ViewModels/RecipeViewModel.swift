//
//  RecipeViewModel.swift
//  MostCulinaryConductor
//

import Foundation
import Combine

class RecipeViewModel: ObservableObject {
    @Published var recipes: [Recipe] = []
    @Published var filteredRecipes: [Recipe] = []
    @Published var searchQuery: String = ""
    @Published var selectedCategory: Recipe.Category?
    @Published var selectedDifficulty: Recipe.Difficulty?
    @Published var favoriteRecipes: [Recipe] = []
    
    private let recipeService = RecipeService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadRecipes()
        setupSearchAndFilters()
        loadFavorites()
    }
    
    private func loadRecipes() {
        recipes = recipeService.fetchRecipes()
        filteredRecipes = recipes
    }
    
    private func setupSearchAndFilters() {
        Publishers.CombineLatest3($searchQuery, $selectedCategory, $selectedDifficulty)
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .sink { [weak self] query, category, difficulty in
                self?.applyFilters(query: query, category: category, difficulty: difficulty)
            }
            .store(in: &cancellables)
    }
    
    private func applyFilters(query: String, category: Recipe.Category?, difficulty: Recipe.Difficulty?) {
        var result = recipes
        
        if !query.isEmpty {
            result = recipeService.searchRecipes(query: query, recipes: result)
        }
        
        if let category = category {
            result = recipeService.filterByCategory(category, recipes: result)
        }
        
        if let difficulty = difficulty {
            result = recipeService.filterByDifficulty(difficulty, recipes: result)
        }
        
        filteredRecipes = result
    }
    
    func toggleFavorite(_ recipe: Recipe) {
        if let index = recipes.firstIndex(where: { $0.id == recipe.id }) {
            recipes[index].isFavorite.toggle()
            saveFavorites()
            updateFavoritesList()
        }
    }
    
    private func saveFavorites() {
        let favoriteIds = recipes.filter { $0.isFavorite }.map { $0.id.uuidString }
        UserDefaults.standard.set(favoriteIds, forKey: "favoriteRecipes")
    }
    
    private func loadFavorites() {
        guard let favoriteIds = UserDefaults.standard.array(forKey: "favoriteRecipes") as? [String] else {
            return
        }
        
        for (index, recipe) in recipes.enumerated() {
            if favoriteIds.contains(recipe.id.uuidString) {
                recipes[index].isFavorite = true
            }
        }
        
        updateFavoritesList()
    }
    
    private func updateFavoritesList() {
        favoriteRecipes = recipes.filter { $0.isFavorite }
    }
    
    func clearFilters() {
        searchQuery = ""
        selectedCategory = nil
        selectedDifficulty = nil
    }
    
    func getRecommendedRecipes() -> [Recipe] {
        let userFavorites = favoriteRecipes
        
        if userFavorites.isEmpty {
            return Array(recipes.shuffled().prefix(3))
        }
        
        let favoriteTags = Set(userFavorites.flatMap { $0.tags })
        let recommendations = recipes.filter { recipe in
            !recipe.isFavorite && recipe.tags.contains(where: { favoriteTags.contains($0) })
        }
        
        return Array(recommendations.shuffled().prefix(3))
    }
}
