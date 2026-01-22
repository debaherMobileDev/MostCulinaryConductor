//
//  MealPlanView.swift
//  MostCulinaryConductor
//

import SwiftUI

struct MealPlanView: View {
    @StateObject private var viewModel = MealPlanViewModel()
    @State private var showCreatePlan = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                if viewModel.mealPlans.isEmpty {
                    VStack(spacing: 24) {
                        Image(systemName: "calendar.badge.clock")
                            .font(.system(size: 80))
                            .foregroundColor(.white.opacity(0.3))
                        
                        Text("No Meal Plans Yet")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Create your first personalized meal plan")
                            .font(.system(size: 16))
                            .foregroundColor(.white.opacity(0.7))
                        
                        Button(action: { showCreatePlan = true }) {
                            Text("Create Meal Plan")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: 200)
                                .frame(height: 56)
                                .background(Color(hex: "f65505"))
                                .cornerRadius(16)
                        }
                        .padding(.top, 20)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.mealPlans) { plan in
                                MealPlanCard(plan: plan) {
                                    viewModel.deleteMealPlan(plan)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Meal Plans")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showCreatePlan = true }) {
                        Image(systemName: "plus")
                            .foregroundColor(.white)
                    }
                }
            }
            .sheet(isPresented: $showCreatePlan) {
                CreateMealPlanView(viewModel: viewModel)
            }
        }
    }
}

struct MealPlanCard: View {
    let plan: MealPlan
    let onDelete: () -> Void
    @State private var showDetail = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(plan.name)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Text("\(formattedDate(plan.startDate)) - \(formattedDate(plan.endDate))")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            
            Divider()
                .background(Color.white.opacity(0.2))
            
            HStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Days")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                    Text("\(plan.meals.count)")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Diet")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                    Text(plan.dietaryPreference.rawValue)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                Button(action: { showDetail = true }) {
                    Text("View Details")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color(hex: "f65505"))
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
        .sheet(isPresented: $showDetail) {
            MealPlanDetailView(plan: plan)
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: date)
    }
}

struct CreateMealPlanView: View {
    @ObservedObject var viewModel: MealPlanViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                Form {
                    Section(header: Text("Start Date").foregroundColor(.white)) {
                        DatePicker("Select Date", selection: $viewModel.startDate, displayedComponents: .date)
                            .datePickerStyle(GraphicalDatePickerStyle())
                    }
                    
                    Section(header: Text("Duration").foregroundColor(.white)) {
                        Picker("Number of Days", selection: $viewModel.numberOfDays) {
                            Text("3 days").tag(3)
                            Text("5 days").tag(5)
                            Text("7 days").tag(7)
                            Text("14 days").tag(14)
                        }
                        .pickerStyle(SegmentedPickerStyle())
                    }
                    
                    Section(header: Text("Dietary Preference").foregroundColor(.white)) {
                        Picker("Preference", selection: $viewModel.selectedDietaryPreference) {
                            ForEach(MealPlan.DietaryPreference.allCases, id: \.self) { preference in
                                Text(preference.rawValue).tag(preference)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                    
                    Section {
                        Button(action: {
                            viewModel.generateNewMealPlan()
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Text("Generate Meal Plan")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .background(Color(hex: "f65505"))
                                .cornerRadius(12)
                        }
                        .listRowBackground(Color.clear)
                    }
                }
            }
            .navigationTitle("Create Meal Plan")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
}

struct MealPlanDetailView: View {
    let plan: MealPlan
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        ForEach(plan.meals) { dayMeal in
                            DayMealCard(dayMeal: dayMeal)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle(plan.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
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

struct DayMealCard: View {
    let dayMeal: DayMeal
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(formattedDate(dayMeal.date))
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("\(dayMeal.totalCalories) cal")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "f65505"))
            }
            
            Divider()
                .background(Color.white.opacity(0.2))
            
            if let breakfast = dayMeal.breakfast {
                MealRow(title: "Breakfast", recipe: breakfast)
            }
            
            if let lunch = dayMeal.lunch {
                MealRow(title: "Lunch", recipe: lunch)
            }
            
            if let dinner = dayMeal.dinner {
                MealRow(title: "Dinner", recipe: dinner)
            }
            
            if !dayMeal.snacks.isEmpty {
                ForEach(dayMeal.snacks) { snack in
                    MealRow(title: "Snack", recipe: snack)
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMM d"
        return formatter.string(from: date)
    }
}

struct MealRow: View {
    let title: String
    let recipe: Recipe
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
                .textCase(.uppercase)
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(recipe.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    
                    HStack(spacing: 12) {
                        Label("\(recipe.cookTime) min", systemImage: "clock")
                        Label("\(recipe.calories) cal", systemImage: "flame")
                    }
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
                }
                
                Spacer()
            }
        }
        .padding(.vertical, 4)
    }
}
