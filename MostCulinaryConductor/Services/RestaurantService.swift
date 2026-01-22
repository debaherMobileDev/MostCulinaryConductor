//
//  RestaurantService.swift
//  MostCulinaryConductor
//

import Foundation
import CoreLocation

class RestaurantService {
    static let shared = RestaurantService()
    
    private init() {}
    
    func fetchRestaurants() -> [Restaurant] {
        return [
            Restaurant(
                name: "Le Bernardin",
                cuisine: "French Seafood",
                address: "155 W 51st St, New York, NY 10019",
                latitude: 40.7614,
                longitude: -73.9776,
                rating: 4.8,
                priceLevel: .luxury,
                phone: "+1 (212) 554-1515",
                description: "Elegant French seafood restaurant with impeccable service and exquisite dishes",
                imageName: "restaurant1"
            ),
            Restaurant(
                name: "Osteria Francescana",
                cuisine: "Italian Fine Dining",
                address: "Via Stella, 22, 41121 Modena MO, Italy",
                latitude: 44.6471,
                longitude: 10.9252,
                rating: 4.9,
                priceLevel: .luxury,
                phone: "+39 059 210118",
                description: "Three-Michelin-starred restaurant offering innovative Italian cuisine",
                imageName: "restaurant2"
            ),
            Restaurant(
                name: "Sukiyabashi Jiro",
                cuisine: "Japanese Sushi",
                address: "Tsukamoto Sogyo Building, Basement Floor 1, 2-15, Ginza 4-chome, Tokyo",
                latitude: 35.6717,
                longitude: 139.7636,
                rating: 4.9,
                priceLevel: .luxury,
                phone: "+81 3-3535-3600",
                description: "World-renowned sushi restaurant, home to master chef Jiro Ono",
                imageName: "restaurant3"
            ),
            Restaurant(
                name: "The Fat Duck",
                cuisine: "Modern British",
                address: "High St, Bray, Maidenhead SL6 2AQ, UK",
                latitude: 51.5074,
                longitude: -0.7040,
                rating: 4.7,
                priceLevel: .luxury,
                phone: "+44 1628 580333",
                description: "Experimental gastronomy with multi-sensory dining experiences",
                imageName: "restaurant4"
            ),
            Restaurant(
                name: "Eleven Madison Park",
                cuisine: "Contemporary American",
                address: "11 Madison Ave, New York, NY 10010",
                latitude: 40.7425,
                longitude: -73.9870,
                rating: 4.8,
                priceLevel: .luxury,
                phone: "+1 (212) 889-0905",
                description: "Plant-based fine dining with seasonal ingredients and artistic presentation",
                imageName: "restaurant5"
            ),
            Restaurant(
                name: "Noma",
                cuisine: "Nordic Cuisine",
                address: "Refshalevej 96, 1432 København, Denmark",
                latitude: 55.6993,
                longitude: 12.6071,
                rating: 4.9,
                priceLevel: .luxury,
                phone: "+45 96 32 97 97",
                description: "Pioneering restaurant focusing on local, seasonal Nordic ingredients",
                imageName: "restaurant6"
            ),
            Restaurant(
                name: "Central",
                cuisine: "Peruvian",
                address: "Av. Pedro de Osma 301, Barranco 15063, Peru",
                latitude: -12.1464,
                longitude: -77.0206,
                rating: 4.8,
                priceLevel: .expensive,
                phone: "+51 1 242 8515",
                description: "Explores Peru's biodiversity through altitude-based tasting menu",
                imageName: "restaurant7"
            ),
            Restaurant(
                name: "Trattoria da Romano",
                cuisine: "Italian Seafood",
                address: "Via Galuppi, 221, 30142 Burano, Italy",
                latitude: 45.4854,
                longitude: 12.4167,
                rating: 4.6,
                priceLevel: .moderate,
                phone: "+39 041 730030",
                description: "Traditional Venetian seafood in the colorful island of Burano",
                imageName: "restaurant8"
            )
        ]
    }
    
    func searchRestaurants(query: String, restaurants: [Restaurant]) -> [Restaurant] {
        guard !query.isEmpty else { return restaurants }
        
        return restaurants.filter { restaurant in
            restaurant.name.lowercased().contains(query.lowercased()) ||
            restaurant.cuisine.lowercased().contains(query.lowercased()) ||
            restaurant.description.lowercased().contains(query.lowercased())
        }
    }
    
    func filterByPriceLevel(_ priceLevel: Restaurant.PriceLevel, restaurants: [Restaurant]) -> [Restaurant] {
        return restaurants.filter { $0.priceLevel == priceLevel }
    }
    
    func filterByCuisine(_ cuisine: String, restaurants: [Restaurant]) -> [Restaurant] {
        return restaurants.filter { $0.cuisine.lowercased().contains(cuisine.lowercased()) }
    }
    
    func nearbyRestaurants(userLocation: CLLocation, restaurants: [Restaurant], radius: Double = 50000) -> [Restaurant] {
        return restaurants.filter { restaurant in
            let restaurantLocation = CLLocation(latitude: restaurant.latitude, longitude: restaurant.longitude)
            let distance = userLocation.distance(from: restaurantLocation)
            return distance <= radius
        }
    }
}
