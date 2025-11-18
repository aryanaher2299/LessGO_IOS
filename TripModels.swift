//
//  TripModels.swift
//  TravelGuideAI
//

import Foundation

struct TripDetails {
    var destination: String
    var origin: String
    var people: Int
    var travelType: String
    var days: Int
    var nights: Int
    var budget: String
    var dates: String
    
    init(destination: String = "", origin: String = "", people: Int = 1, travelType: String = "Solo", days: Int = 1, nights: Int = 1, budget: String = "Mid-range", dates: String = "") {
        self.destination = destination
        self.origin = origin
        self.people = people
        self.travelType = travelType
        self.days = days
        self.nights = nights
        self.budget = budget
        self.dates = dates
    }
}

struct Attraction {
    var name: String
    var description: String
    var location: String
    var importance: String
    var entryFees: String
    var operationDuration: String
    var isSelected: Bool
    
    init(name: String, description: String, location: String, importance: String, entryFees: String = "", operationDuration: String = "", isSelected: Bool = false) {
        self.name = name
        self.description = description
        self.location = location
        self.importance = importance
        self.entryFees = entryFees
        self.operationDuration = operationDuration
        self.isSelected = isSelected
    }
}

struct Hotel {
    var name: String
    var rating: String
    var priceRange: String
    var costPerNight: String
    var location: String
    var pros: [String]
    var cons: [String]
    var isSelected: Bool
    
    init(name: String, rating: String, priceRange: String, costPerNight: String, location: String, pros: [String] = [], cons: [String] = [], isSelected: Bool = false) {
        self.name = name
        self.rating = rating
        self.priceRange = priceRange
        self.costPerNight = costPerNight
        self.location = location
        self.pros = pros
        self.cons = cons
        self.isSelected = isSelected
    }
}

struct Restaurant {
    var name: String
    var cuisineType: String
    var rating: String
    var priceRange: String
    var costForTwo: String
    var location: String
    var pros: [String]
    var cons: [String]
    var isSelected: Bool
    
    init(name: String, cuisineType: String, rating: String, priceRange: String, costForTwo: String, location: String, pros: [String] = [], cons: [String] = [], isSelected: Bool = false) {
        self.name = name
        self.cuisineType = cuisineType
        self.rating = rating
        self.priceRange = priceRange
        self.costForTwo = costForTwo
        self.location = location
        self.pros = pros
        self.cons = cons
        self.isSelected = isSelected
    }
}

enum PlannerItemType {
    case attraction
    case hotel
    case restaurant
}

struct PlannerItem {
    var type: PlannerItemType
    var name: String
    var location: String
    var details: String
}
