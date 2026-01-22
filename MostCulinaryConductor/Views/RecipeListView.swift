//
//  RecipeListView.swift
//  MostCulinaryConductor
//

import SwiftUI

struct RecipeListView: View {
    @StateObject private var viewModel = RecipeViewModel()
    @State private var selectedRecipe: Recipe?
    @State private var showFilters = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    SearchBar(text: $viewModel.searchQuery)
                        .padding()
                    
                    ScrollView {
                        VStack(spacing: 16) {
                            if viewModel.filteredRecipes.isEmpty {
                                EmptyStateView(message: "No recipes found")
                                    .padding(.top, 100)
                            } else {
                                LazyVStack(spacing: 16) {
                                    ForEach(viewModel.filteredRecipes) { recipe in
                                        RecipeCard(recipe: recipe, isFavorite: recipe.isFavorite) {
                                            viewModel.toggleFavorite(recipe)
                                        }
                                        .onTapGesture {
                                            selectedRecipe = recipe
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationTitle("Recipes")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showFilters.toggle() }) {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .foregroundColor(.white)
                    }
                }
            }
            .sheet(item: $selectedRecipe) { recipe in
                RecipeDetailView(recipe: recipe, isFavorite: recipe.isFavorite) {
                    viewModel.toggleFavorite(recipe)
                }
            }
            .sheet(isPresented: $showFilters) {
                FilterView(viewModel: viewModel)
            }
        }
    }
}

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.6))
            
            TextField("Search recipes...", text: $text)
                .foregroundColor(.white)
                .accentColor(Color(hex: "f65505"))
            
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.white.opacity(0.6))
                }
            }
        }
        .padding(12)
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
}

struct RecipeCard: View {
    let recipe: Recipe
    let isFavorite: Bool
    let onFavoriteToggle: () -> Void
    
    private var recipeGradient: LinearGradient {
        let gradients: [String: [Color]] = [
            "Truffle Risotto": [Color(hex: "FFB88C"), Color(hex: "DE6262")],
            "Seared Salmon with Lemon Butter": [Color(hex: "FF9A8B"), Color(hex: "FF6A88")],
            "Classic French Croissants": [Color(hex: "FFDAA0"), Color(hex: "FFB347")],
            "Mediterranean Quinoa Bowl": [Color(hex: "A8E063"), Color(hex: "56AB2F")],
            "Chocolate Lava Cake": [Color(hex: "8E2DE2"), Color(hex: "4A00E0")],
            "Thai Green Curry": [Color(hex: "56CCF2"), Color(hex: "2F80ED")]
        ]
        
        let colors = gradients[recipe.name] ?? [Color(hex: "f65505"), Color(hex: "003265")]
        return LinearGradient(gradient: Gradient(colors: colors), startPoint: .topLeading, endPoint: .bottomTrailing)
    }
    
    private var recipeIcon: String {
        let icons: [String: String] = [
            "Truffle Risotto": "🍚",
            "Seared Salmon with Lemon Butter": "🐟",
            "Classic French Croissants": "🥐",
            "Mediterranean Quinoa Bowl": "🥗",
            "Chocolate Lava Cake": "🍰",
            "Thai Green Curry": "🍛"
        ]
        return icons[recipe.name] ?? "🍽️"
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack(alignment: .topTrailing) {
                ZStack {
                    recipeGradient
                        .frame(height: 180)
                        .cornerRadius(12)
                    
                    Text(recipeIcon)
                        .font(.system(size: 80))
                }
                
                Button(action: onFavoriteToggle) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(isFavorite ? Color(hex: "f65505") : .white)
                        .padding(12)
                        .background(Color.black.opacity(0.3))
                        .clipShape(Circle())
                }
                .padding(12)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(recipe.name)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(recipe.description)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(2)
                
                HStack(spacing: 16) {
                    Label("\(recipe.cookTime) min", systemImage: "clock")
                    Label(recipe.difficulty.rawValue, systemImage: "chart.bar")
                    Label("\(recipe.calories) cal", systemImage: "flame")
                }
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
            }
            .padding(.horizontal, 4)
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }
}

struct RecipeDetailView: View {
    let recipe: Recipe
    let isFavorite: Bool
    let onFavoriteToggle: () -> Void
    @Environment(\.presentationMode) var presentationMode
    
    private var recipeGradient: LinearGradient {
        let gradients: [String: [Color]] = [
            "Truffle Risotto": [Color(hex: "FFB88C"), Color(hex: "DE6262")],
            "Seared Salmon with Lemon Butter": [Color(hex: "FF9A8B"), Color(hex: "FF6A88")],
            "Classic French Croissants": [Color(hex: "FFDAA0"), Color(hex: "FFB347")],
            "Mediterranean Quinoa Bowl": [Color(hex: "A8E063"), Color(hex: "56AB2F")],
            "Chocolate Lava Cake": [Color(hex: "8E2DE2"), Color(hex: "4A00E0")],
            "Thai Green Curry": [Color(hex: "56CCF2"), Color(hex: "2F80ED")]
        ]
        
        let colors = gradients[recipe.name] ?? [Color(hex: "f65505"), Color(hex: "003265")]
        return LinearGradient(gradient: Gradient(colors: colors), startPoint: .topLeading, endPoint: .bottomTrailing)
    }
    
    private var recipeIcon: String {
        let icons: [String: String] = [
            "Truffle Risotto": "🍚",
            "Seared Salmon with Lemon Butter": "🐟",
            "Classic French Croissants": "🥐",
            "Mediterranean Quinoa Bowl": "🥗",
            "Chocolate Lava Cake": "🍰",
            "Thai Green Curry": "🍛"
        ]
        return icons[recipe.name] ?? "🍽️"
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        ZStack {
                            recipeGradient
                                .frame(height: 250)
                                .cornerRadius(16)
                            
                            Text(recipeIcon)
                                .font(.system(size: 120))
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text(recipe.name)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text(recipe.description)
                                .font(.system(size: 16, weight: .regular))
                                .foregroundColor(.white.opacity(0.8))
                            
                            HStack(spacing: 20) {
                                InfoBadge(icon: "clock", text: "\(recipe.cookTime) min")
                                InfoBadge(icon: "person.2", text: "\(recipe.servings) servings")
                                InfoBadge(icon: "chart.bar", text: recipe.difficulty.rawValue)
                            }
                            .padding(.top, 8)
                        }
                        
                        Divider()
                            .background(Color.white.opacity(0.2))
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Ingredients")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                            
                            ForEach(recipe.ingredients) { ingredient in
                                HStack {
                                    Image(systemName: "circle.fill")
                                        .font(.system(size: 6))
                                        .foregroundColor(Color(hex: "f65505"))
                                    
                                    Text(ingredient.name)
                                        .foregroundColor(.white)
                                    
                                    Spacer()
                                    
                                    Text(ingredient.amount)
                                        .foregroundColor(.white.opacity(0.7))
                                }
                                .font(.system(size: 15))
                            }
                        }
                        
                        Divider()
                            .background(Color.white.opacity(0.2))
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Instructions")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                            
                            ForEach(Array(recipe.instructions.enumerated()), id: \.offset) { index, instruction in
                                HStack(alignment: .top, spacing: 12) {
                                    Text("\(index + 1)")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(.white)
                                        .frame(width: 28, height: 28)
                                        .background(Color(hex: "f65505"))
                                        .clipShape(Circle())
                                    
                                    Text(instruction)
                                        .font(.system(size: 15))
                                        .foregroundColor(.white.opacity(0.9))
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                        
                        Spacer(minLength: 40)
                    }
                    .padding()
                }
            }
            .navigationTitle("Recipe Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.white)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: onFavoriteToggle) {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(isFavorite ? Color(hex: "f65505") : .white)
                    }
                }
            }
        }
    }
}

struct InfoBadge: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
            Text(text)
        }
        .font(.system(size: 13, weight: .medium))
        .foregroundColor(.white)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color.white.opacity(0.1))
        .cornerRadius(8)
    }
}

struct FilterView: View {
    @ObservedObject var viewModel: RecipeViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                Form {
                    Section(header: Text("Category").foregroundColor(.white)) {
                        Picker("Category", selection: $viewModel.selectedCategory) {
                            Text("All").tag(nil as Recipe.Category?)
                            ForEach(Recipe.Category.allCases, id: \.self) { category in
                                Text(category.rawValue).tag(category as Recipe.Category?)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                    
                    Section(header: Text("Difficulty").foregroundColor(.white)) {
                        Picker("Difficulty", selection: $viewModel.selectedDifficulty) {
                            Text("All").tag(nil as Recipe.Difficulty?)
                            ForEach(Recipe.Difficulty.allCases, id: \.self) { difficulty in
                                Text(difficulty.rawValue).tag(difficulty as Recipe.Difficulty?)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                }
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Clear") {
                        viewModel.clearFilters()
                    }
                    .foregroundColor(.white)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
}

struct EmptyStateView: View {
    let message: String
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 60))
                .foregroundColor(.white.opacity(0.3))
            
            Text(message)
                .font(.system(size: 17, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
        }
    }
}
