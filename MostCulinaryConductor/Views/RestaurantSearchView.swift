//
//  RestaurantSearchView.swift
//  MostCulinaryConductor
//

import SwiftUI
import MapKit

struct RestaurantSearchView: View {
    @StateObject private var viewModel = RestaurantViewModel()
    @State private var showMap = false
    @State private var selectedRestaurant: Restaurant?
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    SearchBar(text: $viewModel.searchQuery)
                        .padding()
                    
                    HStack {
                        Button(action: { showMap = false }) {
                            HStack {
                                Image(systemName: "list.bullet")
                                Text("List")
                            }
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(showMap ? .white.opacity(0.6) : .white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 40)
                            .background(showMap ? Color.clear : Color(hex: "f65505"))
                            .cornerRadius(10)
                        }
                        
                        Button(action: { showMap = true }) {
                            HStack {
                                Image(systemName: "map")
                                Text("Map")
                            }
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(showMap ? .white : .white.opacity(0.6))
                            .frame(maxWidth: .infinity)
                            .frame(height: 40)
                            .background(showMap ? Color(hex: "f65505") : Color.clear)
                            .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 12)
                    
                    if showMap {
                        RestaurantMapView(restaurants: viewModel.filteredRestaurants, selectedRestaurant: $selectedRestaurant)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(viewModel.filteredRestaurants) { restaurant in
                                    RestaurantCard(restaurant: restaurant, isBookmarked: restaurant.isBookmarked) {
                                        viewModel.toggleBookmark(restaurant)
                                    }
                                    .onTapGesture {
                                        selectedRestaurant = restaurant
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationTitle("Restaurants")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $selectedRestaurant) { restaurant in
                RestaurantDetailView(restaurant: restaurant, isBookmarked: restaurant.isBookmarked) {
                    viewModel.toggleBookmark(restaurant)
                }
            }
        }
    }
}

struct RestaurantCard: View {
    let restaurant: Restaurant
    let isBookmarked: Bool
    let onBookmarkToggle: () -> Void
    
    private var restaurantGradient: LinearGradient {
        let gradients: [String: [Color]] = [
            "Le Bernardin": [Color(hex: "667EEA"), Color(hex: "764BA2")],
            "Osteria Francescana": [Color(hex: "F857A6"), Color(hex: "FF5858")],
            "Sukiyabashi Jiro": [Color(hex: "00C9FF"), Color(hex: "92FE9D")],
            "The Fat Duck": [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")],
            "Eleven Madison Park": [Color(hex: "FDC830"), Color(hex: "F37335")],
            "Noma": [Color(hex: "A8E063"), Color(hex: "56AB2F")],
            "Central": [Color(hex: "FF6B6B"), Color(hex: "FFE66D")],
            "Trattoria da Romano": [Color(hex: "4FACFE"), Color(hex: "00F2FE")]
        ]
        
        let colors = gradients[restaurant.name] ?? [Color(hex: "f65505"), Color(hex: "003265")]
        return LinearGradient(gradient: Gradient(colors: colors), startPoint: .topLeading, endPoint: .bottomTrailing)
    }
    
    private var restaurantIcon: String {
        let icons: [String: String] = [
            "Le Bernardin": "🦞",
            "Osteria Francescana": "🍝",
            "Sukiyabashi Jiro": "🍣",
            "The Fat Duck": "🦆",
            "Eleven Madison Park": "🌿",
            "Noma": "🍃",
            "Central": "🌶️",
            "Trattoria da Romano": "🐙"
        ]
        return icons[restaurant.name] ?? "🍽️"
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack(alignment: .topTrailing) {
                ZStack {
                    restaurantGradient
                        .frame(height: 150)
                        .cornerRadius(12)
                    
                    Text(restaurantIcon)
                        .font(.system(size: 70))
                }
                
                Button(action: onBookmarkToggle) {
                    Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                        .foregroundColor(isBookmarked ? Color(hex: "f65505") : .white)
                        .padding(12)
                        .background(Color.black.opacity(0.3))
                        .clipShape(Circle())
                }
                .padding(12)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(restaurant.name)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(restaurant.cuisine)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "f65505"))
                
                HStack(spacing: 16) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", restaurant.rating))
                    }
                    
                    Text(restaurant.priceLevel.rawValue)
                    
                    Text(restaurant.address)
                        .lineLimit(1)
                }
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.7))
            }
            .padding(.horizontal, 4)
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }
}

struct RestaurantMapView: View {
    let restaurants: [Restaurant]
    @Binding var selectedRestaurant: Restaurant?
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 40.7614, longitude: -73.9776),
        span: MKCoordinateSpan(latitudeDelta: 50, longitudeDelta: 50)
    )
    
    var body: some View {
        Map(coordinateRegion: $region, annotationItems: restaurants) { restaurant in
            MapMarker(coordinate: restaurant.coordinate, tint: Color(hex: "f65505"))
        }
        .cornerRadius(0)
    }
}

struct RestaurantDetailView: View {
    let restaurant: Restaurant
    let isBookmarked: Bool
    let onBookmarkToggle: () -> Void
    @Environment(\.presentationMode) var presentationMode
    
    private var restaurantGradient: LinearGradient {
        let gradients: [String: [Color]] = [
            "Le Bernardin": [Color(hex: "667EEA"), Color(hex: "764BA2")],
            "Osteria Francescana": [Color(hex: "F857A6"), Color(hex: "FF5858")],
            "Sukiyabashi Jiro": [Color(hex: "00C9FF"), Color(hex: "92FE9D")],
            "The Fat Duck": [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")],
            "Eleven Madison Park": [Color(hex: "FDC830"), Color(hex: "F37335")],
            "Noma": [Color(hex: "A8E063"), Color(hex: "56AB2F")],
            "Central": [Color(hex: "FF6B6B"), Color(hex: "FFE66D")],
            "Trattoria da Romano": [Color(hex: "4FACFE"), Color(hex: "00F2FE")]
        ]
        
        let colors = gradients[restaurant.name] ?? [Color(hex: "f65505"), Color(hex: "003265")]
        return LinearGradient(gradient: Gradient(colors: colors), startPoint: .topLeading, endPoint: .bottomTrailing)
    }
    
    private var restaurantIcon: String {
        let icons: [String: String] = [
            "Le Bernardin": "🦞",
            "Osteria Francescana": "🍝",
            "Sukiyabashi Jiro": "🍣",
            "The Fat Duck": "🦆",
            "Eleven Madison Park": "🌿",
            "Noma": "🍃",
            "Central": "🌶️",
            "Trattoria da Romano": "🐙"
        ]
        return icons[restaurant.name] ?? "🍽️"
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "003265")
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        ZStack {
                            restaurantGradient
                                .frame(height: 250)
                                .cornerRadius(16)
                            
                            Text(restaurantIcon)
                                .font(.system(size: 120))
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text(restaurant.name)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text(restaurant.cuisine)
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(Color(hex: "f65505"))
                            
                            HStack(spacing: 20) {
                                HStack(spacing: 6) {
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                    Text(String(format: "%.1f", restaurant.rating))
                                        .foregroundColor(.white)
                                }
                                
                                Text(restaurant.priceLevel.rawValue)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.white.opacity(0.1))
                                    .cornerRadius(8)
                            }
                            .font(.system(size: 15, weight: .medium))
                            .padding(.top, 8)
                        }
                        
                        Divider()
                            .background(Color.white.opacity(0.2))
                        
                        VStack(alignment: .leading, spacing: 16) {
                            Text("About")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text(restaurant.description)
                                .font(.system(size: 16))
                                .foregroundColor(.white.opacity(0.8))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        
                        Divider()
                            .background(Color.white.opacity(0.2))
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Location")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                            
                            HStack(spacing: 8) {
                                Image(systemName: "mappin.circle.fill")
                                    .foregroundColor(Color(hex: "f65505"))
                                
                                Text(restaurant.address)
                                    .font(.system(size: 15))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            
                            HStack(spacing: 8) {
                                Image(systemName: "phone.fill")
                                    .foregroundColor(Color(hex: "f65505"))
                                
                                Text(restaurant.phone)
                                    .font(.system(size: 15))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                        }
                        
                        Spacer(minLength: 40)
                    }
                    .padding()
                }
            }
            .navigationTitle("Restaurant Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .foregroundColor(.white)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: onBookmarkToggle) {
                        Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                            .foregroundColor(isBookmarked ? Color(hex: "f65505") : .white)
                    }
                }
            }
        }
    }
}
