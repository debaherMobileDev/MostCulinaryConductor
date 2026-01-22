//
//  Restaurant.swift
//  MostCulinaryConductor
//

import Foundation
import CoreLocation

struct Restaurant: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let cuisine: String
    let address: String
    let latitude: Double
    let longitude: Double
    let rating: Double
    let priceLevel: PriceLevel
    let phone: String
    let description: String
    let imageName: String
    var isBookmarked: Bool
    
    enum PriceLevel: String, Codable, CaseIterable {
        case budget = "$"
        case moderate = "$$"
        case expensive = "$$$"
        case luxury = "$$$$"
    }
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    init(id: UUID = UUID(), name: String, cuisine: String, address: String, latitude: Double, longitude: Double, rating: Double, priceLevel: PriceLevel, phone: String, description: String, imageName: String, isBookmarked: Bool = false) {
        self.id = id
        self.name = name
        self.cuisine = cuisine
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.rating = rating
        self.priceLevel = priceLevel
        self.phone = phone
        self.description = description
        self.imageName = imageName
        self.isBookmarked = isBookmarked
    }
}
