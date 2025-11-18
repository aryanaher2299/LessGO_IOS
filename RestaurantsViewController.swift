//
//  RestaurantsViewController.swift
//  TravelGuideAI
//

import UIKit

class RestaurantsViewController: UIViewController {
    
    let restaurantsScreen = RestaurantsView()
    var tripDetails: TripDetails!
    var selectedAttractions = [Attraction]()
    var selectedHotels = [Hotel]()
    var restaurants = [Restaurant]()
    var selectedRestaurants = [Restaurant]()
    
    override func loadView() {
        view = restaurantsScreen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Select Restaurants"
        
        restaurants = DummyData.restaurants
        
        restaurantsScreen.tableViewRestaurants.delegate = self
        restaurantsScreen.tableViewRestaurants.dataSource = self
        
        restaurantsScreen.buttonPrevious.addTarget(self, action: #selector(onPreviousTapped), for: .touchUpInside)
        restaurantsScreen.buttonSaveItinerary.addTarget(self, action: #selector(onSaveItineraryTapped), for: .touchUpInside)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Regenerate", style: .plain, target: self, action: #selector(onRegenerateTapped))
    }
    
    @objc func onRegenerateTapped() {
        showAlert(message: "Regenerate will fetch new restaurants from API")
    }
    
    @objc func onPreviousTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func onSaveItineraryTapped() {
        let alert = UIAlertController(title: "Save Itinerary", message: "Enter a name for your itinerary", preferredStyle: .alert)
        
        alert.addTextField { textField in
            textField.placeholder = "My Trip to \(self.tripDetails.destination)"
        }
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Save", style: .default) { _ in
            if let name = alert.textFields?.first?.text, !name.isEmpty {
                self.saveItinerary(name: name)
            }
        })
        
        present(alert, animated: true)
    }
    
    func saveItinerary(name: String) {
        let itinerary = SavedItinerary(
            name: name,
            tripDetails: tripDetails,
            attractions: selectedAttractions,
            hotels: selectedHotels,
            restaurants: selectedRestaurants
        )
        
        ItineraryStorageManager.shared.saveItinerary(itinerary)
        
        let summary = """
        Saved itinerary: \(name)
        
        Trip: \(tripDetails.origin) → \(tripDetails.destination)
        Duration: \(tripDetails.days)D \(tripDetails.nights)N
        
        Selected Items:
        - Attractions: \(selectedAttractions.count)
        - Hotels: \(selectedHotels.count)
        - Restaurants: \(selectedRestaurants.count)
        """
        
        let alert = UIAlertController(title: "Success!", message: summary, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "View Trips", style: .default) { _ in
            self.navigationController?.popToRootViewController(animated: true)
        })
        present(alert, animated: true)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Info", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension RestaurantsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return restaurants.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "restaurants", for: indexPath) as! RestaurantTableCell
        
        let restaurant = restaurants[indexPath.row]
        cell.labelName.text = restaurant.name
        cell.labelCuisine.text = restaurant.cuisineType
        cell.labelRating.text = "⭐ \(restaurant.rating)"
        cell.labelPrice.text = "\(restaurant.priceRange) · \(restaurant.costForTwo) for two"
        cell.labelLocation.text = "📍 \(restaurant.location)"
        
        let isSelected = selectedRestaurants.contains { $0.name == restaurant.name }
        cell.buttonAddToPlanner.setTitle(isSelected ? "✓ Added" : "Add to Planner", for: .normal)
        cell.buttonAddToPlanner.tag = indexPath.row
        cell.buttonAddToPlanner.addTarget(self, action: #selector(onAddToPlannerTapped(_:)), for: .touchUpInside)
        
        return cell
    }
    
    @objc func onAddToPlannerTapped(_ sender: UIButton) {
        let index = sender.tag
        var restaurant = restaurants[index]
        
        if let selectedIndex = selectedRestaurants.firstIndex(where: { $0.name == restaurant.name }) {
            selectedRestaurants.remove(at: selectedIndex)
        } else {
            restaurant.isSelected = true
            selectedRestaurants.append(restaurant)
        }
        
        restaurantsScreen.tableViewRestaurants.reloadData()
    }
}
