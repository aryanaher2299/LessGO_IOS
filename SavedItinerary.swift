//
//  SavedItinerary.swift
//  TravelGuideAI
//

import Foundation

struct SavedItinerary: Codable {
    var id: String
    var name: String
    var tripDetails: CodableTripDetails
    var attractions: [String]
    var hotels: [String]
    var restaurants: [String]
    var dateSaved: Date
    
    init(name: String, tripDetails: TripDetails, attractions: [Attraction], hotels: [Hotel], restaurants: [Restaurant]) {
        self.id = UUID().uuidString
        self.name = name
        self.tripDetails = CodableTripDetails(from: tripDetails)
        self.attractions = attractions.map { $0.name }
        self.hotels = hotels.map { $0.name }
        self.restaurants = restaurants.map { $0.name }
        self.dateSaved = Date()
    }
}

struct CodableTripDetails: Codable {
    var destination: String
    var origin: String
    var people: Int
    var travelType: String
    var days: Int
    var nights: Int
    var budget: String
    var dates: String
    
    init(from tripDetails: TripDetails) {
        self.destination = tripDetails.destination
        self.origin = tripDetails.origin
        self.people = tripDetails.people
        self.travelType = tripDetails.travelType
        self.days = tripDetails.days
        self.nights = tripDetails.nights
        self.budget = tripDetails.budget
        self.dates = tripDetails.dates
    }
}
