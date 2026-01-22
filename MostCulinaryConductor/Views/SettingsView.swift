//
//  SettingsView.swift
//  MostCulinaryConductor
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = true
    @State private var showDeleteConfirmation = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                Form {
                    Section(header: Text("Appearance").foregroundColor(.white)) {
                        Toggle("Dark Mode", isOn: $isDarkMode)
                            .tint(Color(hex: "f65505"))
                    }
                    
                    Section(header: Text("Account").foregroundColor(.white)) {
                        Button(action: {
                            showDeleteConfirmation = true
                        }) {
                            HStack {
                                Image(systemName: "trash")
                                Text("Delete All Data")
                            }
                            .foregroundColor(.red)
                        }
                    }
                    
                    Section(header: Text("About").foregroundColor(.white)) {
                        HStack {
                            Text("Version")
                            Spacer()
                            Text("1.0.0")
                                .foregroundColor(.white.opacity(0.6))
                        }
                        
                        HStack {
                            Text("App Name")
                            Spacer()
                            Text("MostCulinary Conductor")
                                .foregroundColor(.white.opacity(0.6))
                        }
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .alert(isPresented: $showDeleteConfirmation) {
                Alert(
                    title: Text("Delete All Data"),
                    message: Text("Are you sure you want to delete all your data? This action cannot be undone."),
                    primaryButton: .destructive(Text("Delete")) {
                        deleteAllData()
                    },
                    secondaryButton: .cancel()
                )
            }
        }
    }
    
    private func deleteAllData() {
        UserDefaults.standard.removeObject(forKey: "favoriteRecipes")
        UserDefaults.standard.removeObject(forKey: "savedMealPlans")
        UserDefaults.standard.removeObject(forKey: "bookmarkedRestaurants")
        UserDefaults.standard.removeObject(forKey: "hasCompletedOnboarding")
    }
}
