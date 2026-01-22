//
//  RecipeService.swift
//  MostCulinaryConductor
//

import Foundation

class RecipeService {
    static let shared = RecipeService()
    
    private init() {}
    
    func fetchRecipes() -> [Recipe] {
        return [
            Recipe(
                name: "Truffle Risotto",
                description: "Creamy Arborio rice infused with white truffle oil and Parmigiano-Reggiano",
                imageName: "recipe1",
                cookTime: 45,
                servings: 4,
                difficulty: .medium,
                category: .dinner,
                ingredients: [
                    Ingredient(name: "Arborio rice", amount: "2 cups"),
                    Ingredient(name: "White truffle oil", amount: "2 tbsp"),
                    Ingredient(name: "Parmigiano-Reggiano", amount: "1 cup grated"),
                    Ingredient(name: "Vegetable broth", amount: "6 cups"),
                    Ingredient(name: "White wine", amount: "1/2 cup"),
                    Ingredient(name: "Shallots", amount: "2 minced"),
                    Ingredient(name: "Butter", amount: "4 tbsp"),
                    Ingredient(name: "Fresh parsley", amount: "1/4 cup chopped")
                ],
                instructions: [
                    "Heat vegetable broth in a saucepan and keep warm on low heat",
                    "In a large pan, melt 2 tbsp butter and sauté shallots until translucent",
                    "Add Arborio rice and toast for 2 minutes, stirring constantly",
                    "Pour in white wine and stir until absorbed",
                    "Add broth one ladle at a time, stirring frequently until absorbed before adding more",
                    "Continue until rice is creamy and al dente, about 25 minutes",
                    "Remove from heat and stir in remaining butter, Parmigiano-Reggiano, and truffle oil",
                    "Season with salt and pepper, garnish with parsley and serve immediately"
                ],
                calories: 425,
                tags: ["Italian", "Gourmet", "Vegetarian"]
            ),
            Recipe(
                name: "Seared Salmon with Lemon Butter",
                description: "Pan-seared Atlantic salmon with a zesty lemon butter sauce and fresh herbs",
                imageName: "recipe2",
                cookTime: 25,
                servings: 2,
                difficulty: .easy,
                category: .dinner,
                ingredients: [
                    Ingredient(name: "Salmon fillets", amount: "2 (6 oz each)"),
                    Ingredient(name: "Butter", amount: "4 tbsp"),
                    Ingredient(name: "Lemon juice", amount: "2 tbsp"),
                    Ingredient(name: "Garlic", amount: "2 cloves minced"),
                    Ingredient(name: "Fresh dill", amount: "2 tbsp chopped"),
                    Ingredient(name: "Olive oil", amount: "2 tbsp"),
                    Ingredient(name: "Salt and pepper", amount: "to taste")
                ],
                instructions: [
                    "Pat salmon fillets dry and season both sides with salt and pepper",
                    "Heat olive oil in a skillet over medium-high heat",
                    "Place salmon skin-side up and cook for 4-5 minutes",
                    "Flip and cook for another 3-4 minutes until desired doneness",
                    "Remove salmon and set aside",
                    "In the same pan, melt butter and add garlic",
                    "Add lemon juice and dill, stir for 1 minute",
                    "Pour sauce over salmon and serve with your choice of vegetables"
                ],
                calories: 385,
                tags: ["Seafood", "Healthy", "Quick"]
            ),
            Recipe(
                name: "Classic French Croissants",
                description: "Buttery, flaky croissants made with laminated dough",
                imageName: "recipe3",
                cookTime: 240,
                servings: 12,
                difficulty: .hard,
                category: .breakfast,
                ingredients: [
                    Ingredient(name: "All-purpose flour", amount: "4 cups"),
                    Ingredient(name: "Butter", amount: "1 1/4 cups cold"),
                    Ingredient(name: "Milk", amount: "1 cup warm"),
                    Ingredient(name: "Active dry yeast", amount: "2 1/4 tsp"),
                    Ingredient(name: "Sugar", amount: "1/4 cup"),
                    Ingredient(name: "Salt", amount: "2 tsp"),
                    Ingredient(name: "Egg", amount: "1 for egg wash")
                ],
                instructions: [
                    "Dissolve yeast in warm milk with 1 tbsp sugar, let sit 10 minutes",
                    "Mix flour, remaining sugar, and salt in a large bowl",
                    "Add yeast mixture and knead until smooth, about 5 minutes",
                    "Wrap dough and refrigerate for 1 hour",
                    "Roll out dough into a rectangle and place cold butter in center",
                    "Fold dough over butter and roll out again",
                    "Perform three letter folds, refrigerating 30 minutes between each",
                    "Roll out dough and cut into triangles",
                    "Roll each triangle from base to tip to form croissants",
                    "Let rise for 2 hours at room temperature",
                    "Brush with egg wash and bake at 400°F for 15-20 minutes until golden",
                    "Cool on wire rack before serving"
                ],
                calories: 310,
                tags: ["French", "Pastry", "Breakfast"]
            ),
            Recipe(
                name: "Mediterranean Quinoa Bowl",
                description: "Nutritious quinoa bowl with roasted vegetables, feta, and tahini dressing",
                imageName: "recipe4",
                cookTime: 35,
                servings: 4,
                difficulty: .easy,
                category: .lunch,
                ingredients: [
                    Ingredient(name: "Quinoa", amount: "1 1/2 cups"),
                    Ingredient(name: "Cherry tomatoes", amount: "2 cups halved"),
                    Ingredient(name: "Cucumber", amount: "1 diced"),
                    Ingredient(name: "Red onion", amount: "1/2 diced"),
                    Ingredient(name: "Feta cheese", amount: "1 cup crumbled"),
                    Ingredient(name: "Kalamata olives", amount: "1/2 cup"),
                    Ingredient(name: "Tahini", amount: "1/4 cup"),
                    Ingredient(name: "Lemon juice", amount: "3 tbsp"),
                    Ingredient(name: "Chickpeas", amount: "1 can drained")
                ],
                instructions: [
                    "Cook quinoa according to package directions and let cool",
                    "Toss cherry tomatoes with olive oil and roast at 400°F for 15 minutes",
                    "In a large bowl, combine quinoa, roasted tomatoes, cucumber, and red onion",
                    "Add chickpeas and olives",
                    "Whisk together tahini, lemon juice, and water to make dressing",
                    "Pour dressing over quinoa mixture and toss well",
                    "Top with crumbled feta cheese",
                    "Serve chilled or at room temperature"
                ],
                calories: 395,
                tags: ["Healthy", "Vegetarian", "Mediterranean"]
            ),
            Recipe(
                name: "Chocolate Lava Cake",
                description: "Decadent individual chocolate cakes with molten centers",
                imageName: "recipe5",
                cookTime: 20,
                servings: 4,
                difficulty: .medium,
                category: .dessert,
                ingredients: [
                    Ingredient(name: "Dark chocolate", amount: "6 oz chopped"),
                    Ingredient(name: "Butter", amount: "1/2 cup"),
                    Ingredient(name: "Eggs", amount: "2 whole"),
                    Ingredient(name: "Egg yolks", amount: "2"),
                    Ingredient(name: "Sugar", amount: "1/4 cup"),
                    Ingredient(name: "All-purpose flour", amount: "2 tbsp"),
                    Ingredient(name: "Vanilla extract", amount: "1 tsp"),
                    Ingredient(name: "Powdered sugar", amount: "for dusting")
                ],
                instructions: [
                    "Preheat oven to 425°F and butter 4 ramekins",
                    "Melt chocolate and butter together in a double boiler",
                    "In a bowl, whisk eggs, egg yolks, and sugar until thick",
                    "Fold melted chocolate into egg mixture",
                    "Add flour and vanilla, mix until just combined",
                    "Divide batter among prepared ramekins",
                    "Bake for 12-14 minutes until edges are set but centers jiggle",
                    "Let cool for 1 minute, then invert onto plates",
                    "Dust with powdered sugar and serve immediately with ice cream"
                ],
                calories: 445,
                tags: ["Dessert", "Chocolate", "Gourmet"]
            ),
            Recipe(
                name: "Thai Green Curry",
                description: "Aromatic coconut curry with vegetables and fragrant Thai basil",
                imageName: "recipe6",
                cookTime: 30,
                servings: 4,
                difficulty: .medium,
                category: .dinner,
                ingredients: [
                    Ingredient(name: "Green curry paste", amount: "3 tbsp"),
                    Ingredient(name: "Coconut milk", amount: "2 cans"),
                    Ingredient(name: "Chicken breast", amount: "1 lb cubed"),
                    Ingredient(name: "Bell peppers", amount: "2 sliced"),
                    Ingredient(name: "Bamboo shoots", amount: "1 cup"),
                    Ingredient(name: "Thai basil", amount: "1 cup leaves"),
                    Ingredient(name: "Fish sauce", amount: "2 tbsp"),
                    Ingredient(name: "Brown sugar", amount: "1 tbsp"),
                    Ingredient(name: "Jasmine rice", amount: "for serving")
                ],
                instructions: [
                    "Heat a large pan or wok over medium-high heat",
                    "Add curry paste and fry for 1-2 minutes until fragrant",
                    "Pour in half the coconut milk and stir to combine",
                    "Add chicken and cook until no longer pink",
                    "Add remaining coconut milk, bell peppers, and bamboo shoots",
                    "Simmer for 10 minutes until vegetables are tender",
                    "Stir in fish sauce and brown sugar",
                    "Add Thai basil leaves and cook for 1 minute",
                    "Serve over jasmine rice"
                ],
                calories: 520,
                tags: ["Thai", "Spicy", "Curry"]
            )
        ]
    }
    
    func searchRecipes(query: String, recipes: [Recipe]) -> [Recipe] {
        guard !query.isEmpty else { return recipes }
        
        return recipes.filter { recipe in
            recipe.name.lowercased().contains(query.lowercased()) ||
            recipe.description.lowercased().contains(query.lowercased()) ||
            recipe.tags.contains { $0.lowercased().contains(query.lowercased()) }
        }
    }
    
    func filterByCategory(_ category: Recipe.Category, recipes: [Recipe]) -> [Recipe] {
        return recipes.filter { $0.category == category }
    }
    
    func filterByDifficulty(_ difficulty: Recipe.Difficulty, recipes: [Recipe]) -> [Recipe] {
        return recipes.filter { $0.difficulty == difficulty }
    }
}
