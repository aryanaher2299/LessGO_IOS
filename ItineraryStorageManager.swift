//
//  ItineraryStorageManager.swift
//  TravelGuideAI
//

import Foundation

class ItineraryStorageManager {
    static let shared = ItineraryStorageManager()
    private let userDefaults = UserDefaults.standard
    private let key = "savedItineraries"
    
    func saveItinerary(_ itinerary: SavedItinerary) {
        var itineraries = getAllItineraries()
        itineraries.append(itinerary)
        
        if let encoded = try? JSONEncoder().encode(itineraries) {
            userDefaults.set(encoded, forKey: key)
        }
    }
    
    func getAllItineraries() -> [SavedItinerary] {
        if let data = userDefaults.data(forKey: key),
           let decoded = try? JSONDecoder().decode([SavedItinerary].self, from: data) {
            return decoded
        }
        return []
    }
    
    func deleteItinerary(at index: Int) {
        var itineraries = getAllItineraries()
        itineraries.remove(at: index)
        
        if let encoded = try? JSONEncoder().encode(itineraries) {
            userDefaults.set(encoded, forKey: key)
        }
    }
}
