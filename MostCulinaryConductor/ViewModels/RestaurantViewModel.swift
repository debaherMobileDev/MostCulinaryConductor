//
//  RestaurantViewModel.swift
//  MostCulinaryConductor
//

import Foundation
import Combine

class RestaurantViewModel: ObservableObject {
    @Published var restaurants: [Restaurant] = []
    @Published var filteredRestaurants: [Restaurant] = []
    @Published var searchQuery: String = ""
    @Published var selectedPriceLevel: Restaurant.PriceLevel?
    @Published var bookmarkedRestaurants: [Restaurant] = []
    
    private let restaurantService = RestaurantService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadRestaurants()
        setupSearchAndFilters()
        loadBookmarks()
    }
    
    private func loadRestaurants() {
        restaurants = restaurantService.fetchRestaurants()
        filteredRestaurants = restaurants
    }
    
    private func setupSearchAndFilters() {
        Publishers.CombineLatest($searchQuery, $selectedPriceLevel)
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .sink { [weak self] query, priceLevel in
                self?.applyFilters(query: query, priceLevel: priceLevel)
            }
            .store(in: &cancellables)
    }
    
    private func applyFilters(query: String, priceLevel: Restaurant.PriceLevel?) {
        var result = restaurants
        
        if !query.isEmpty {
            result = restaurantService.searchRestaurants(query: query, restaurants: result)
        }
        
        if let priceLevel = priceLevel {
            result = restaurantService.filterByPriceLevel(priceLevel, restaurants: result)
        }
        
        filteredRestaurants = result
    }
    
    func toggleBookmark(_ restaurant: Restaurant) {
        if let index = restaurants.firstIndex(where: { $0.id == restaurant.id }) {
            restaurants[index].isBookmarked.toggle()
            saveBookmarks()
            updateBookmarksList()
        }
    }
    
    private func saveBookmarks() {
        let bookmarkedIds = restaurants.filter { $0.isBookmarked }.map { $0.id.uuidString }
        UserDefaults.standard.set(bookmarkedIds, forKey: "bookmarkedRestaurants")
    }
    
    private func loadBookmarks() {
        guard let bookmarkedIds = UserDefaults.standard.array(forKey: "bookmarkedRestaurants") as? [String] else {
            return
        }
        
        for (index, restaurant) in restaurants.enumerated() {
            if bookmarkedIds.contains(restaurant.id.uuidString) {
                restaurants[index].isBookmarked = true
            }
        }
        
        updateBookmarksList()
    }
    
    private func updateBookmarksList() {
        bookmarkedRestaurants = restaurants.filter { $0.isBookmarked }
    }
    
    func clearFilters() {
        searchQuery = ""
        selectedPriceLevel = nil
    }
}
