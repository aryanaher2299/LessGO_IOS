# LessGO for iOS 🧳

The iOS companion to **LessGO**, an AI-powered travel planner. Enter your trip details and LessGO suggests attractions, hotels and restaurants, then lets you build and save itineraries on your phone.

## Features
- **Trip form:** destination, origin, travelers, travel type, days/nights, budget and dates
- **Attractions, hotels and restaurants:** browse suggestions and pick what to include
- **Itineraries:** save trips locally and revisit them under **My Trips**

## Tech stack
- Swift, UIKit with storyboards and programmatic views
- Model layer in `TripModels.swift` (trip details, attractions, hotels, restaurants)
- Local persistence via `ItineraryStorageManager`
- XCTest unit and UI test targets

## Run it
```bash
git clone https://github.com/aryanaher2299/LessGO_IOS.git
open LessGO_IOS/LessGO_IOS.xcodeproj
```
Build and run on an iOS simulator from Xcode.

## Author
Aryan Aher · [GitHub](https://github.com/aryanaher2299) · [LinkedIn](https://linkedin.com/in/aher-aryan)
