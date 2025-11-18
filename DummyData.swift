//
//  DummyData.swift
//  TravelGuideAI
//

import Foundation

class DummyData {
    static let attractions = [
        Attraction(name: "Gateway of India", description: "Iconic monument built in 1924", location: "Apollo Bunder, Mumbai", importance: "must see", entryFees: "Free", operationDuration: "Open 24 hours"),
        Attraction(name: "Marine Drive", description: "Beautiful seaside promenade", location: "South Mumbai", importance: "must see", entryFees: "Free", operationDuration: "Open 24 hours"),
        Attraction(name: "Elephanta Caves", description: "Ancient rock-cut caves", location: "Elephanta Island", importance: "must see", entryFees: "₹40", operationDuration: "9 AM - 5 PM"),
        Attraction(name: "Haji Ali Dargah", description: "Mosque on island", location: "Worli, Mumbai", importance: "can see if time permits", entryFees: "Free", operationDuration: "5:30 AM - 10 PM"),
        Attraction(name: "Colaba Causeway", description: "Popular shopping street", location: "Colaba", importance: "can see if time permits", entryFees: "Free", operationDuration: "All day"),
        Attraction(name: "Chhatrapati Shivaji Terminus", description: "Historic railway station", location: "Fort, Mumbai", importance: "must see", entryFees: "Free", operationDuration: "Open 24 hours"),
        Attraction(name: "Juhu Beach", description: "Popular beach destination", location: "Juhu", importance: "can see if time permits", entryFees: "Free", operationDuration: "Open 24 hours"),
        Attraction(name: "Siddhivinayak Temple", description: "Famous Hindu temple", location: "Prabhadevi", importance: "must see", entryFees: "Free", operationDuration: "5:30 AM - 9:45 PM"),
        Attraction(name: "Bandra-Worli Sea Link", description: "Architectural marvel bridge", location: "Bandra to Worli", importance: "must see", entryFees: "Toll charges", operationDuration: "Open 24 hours"),
        Attraction(name: "Sanjay Gandhi National Park", description: "Large national park in city", location: "Borivali", importance: "can see if time permits", entryFees: "₹50", operationDuration: "7:30 AM - 6 PM")
    ]
    
    static let hotels = [
        Hotel(name: "Taj Mahal Palace", rating: "4.8", priceRange: "₹₹₹₹", costPerNight: "₹15,000", location: "Colaba, Mumbai", pros: ["Iconic heritage hotel", "Excellent service", "Great location"], cons: ["Very expensive", "Can be crowded"]),
        Hotel(name: "The Oberoi Mumbai", rating: "4.7", priceRange: "₹₹₹₹", costPerNight: "₹12,000", location: "Nariman Point", pros: ["Ocean views", "Luxury amenities", "Fine dining"], cons: ["Premium pricing", "Far from airport"]),
        Hotel(name: "ITC Maratha", rating: "4.6", priceRange: "₹₹₹", costPerNight: "₹8,000", location: "Andheri East", pros: ["Near airport", "Spacious rooms", "Good food"], cons: ["Far from city center", "Business hotel vibe"]),
        Hotel(name: "Trident Bandra Kurla", rating: "4.5", priceRange: "₹₹₹", costPerNight: "₹7,500", location: "BKC, Mumbai", pros: ["Modern facilities", "Business district", "Good restaurants"], cons: ["Not touristy area", "Traffic congestion"]),
        Hotel(name: "Hotel Marine Plaza", rating: "4.2", priceRange: "₹₹", costPerNight: "₹4,500", location: "Marine Drive", pros: ["Sea facing rooms", "Central location", "Value for money"], cons: ["Older property", "Small rooms"]),
        Hotel(name: "FabHotel Prime", rating: "4.0", priceRange: "₹", costPerNight: "₹2,500", location: "Andheri West", pros: ["Budget friendly", "Clean rooms", "Good service"], cons: ["Basic amenities", "Small property"])
    ]
    
    static let restaurants = [
        Restaurant(name: "Britannia & Co.", cuisineType: "Parsi", rating: "4.6", priceRange: "₹₹", costForTwo: "₹800", location: "Ballard Estate", pros: ["Authentic Parsi cuisine", "Historic place", "Berry Pulao"], cons: ["Long waiting time", "Limited seating"]),
        Restaurant(name: "Trishna", cuisineType: "Seafood", rating: "4.7", priceRange: "₹₹₹", costForTwo: "₹2,000", location: "Fort, Mumbai", pros: ["Fresh seafood", "Butter garlic crab", "Good ambiance"], cons: ["Expensive", "Crowded"]),
        Restaurant(name: "Cafe Mondegar", cuisineType: "Continental", rating: "4.3", priceRange: "₹₹", costForTwo: "₹900", location: "Colaba", pros: ["Great atmosphere", "Live music", "Good breakfast"], cons: ["Can be noisy", "Service can be slow"]),
        Restaurant(name: "Bademiya", cuisineType: "Mughlai", rating: "4.4", priceRange: "₹", costForTwo: "₹500", location: "Colaba", pros: ["Late night food", "Seekh kebabs", "Street food vibe"], cons: ["No seating", "Very crowded"]),
        Restaurant(name: "Mahesh Lunch Home", cuisineType: "Seafood", rating: "4.5", priceRange: "₹₹", costForTwo: "₹1,200", location: "Fort", pros: ["Mangalorean seafood", "Crab dishes", "Good portions"], cons: ["Wait times", "Limited parking"]),
        Restaurant(name: "Theobroma", cuisineType: "Bakery/Cafe", rating: "4.6", priceRange: "₹", costForTwo: "₹600", location: "Multiple locations", pros: ["Amazing desserts", "Brownies", "Quick bites"], cons: ["Limited seating", "Can sell out"])
    ]
}
