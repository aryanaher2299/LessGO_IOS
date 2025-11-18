//
//  MyTripsViewController.swift
//  TravelGuideAI
//

import UIKit

class MyTripsViewController: UIViewController {
    
    let myTripsScreen = MyTripsView()
    var savedItineraries = [SavedItinerary]()
    
    override func loadView() {
        view = myTripsScreen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Your Trips"
        
        myTripsScreen.tableViewItineraries.delegate = self
        myTripsScreen.tableViewItineraries.dataSource = self
        
        myTripsScreen.buttonNewTrip.addTarget(self, action: #selector(onNewTripTapped), for: .touchUpInside)
        
        loadItineraries()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadItineraries()
    }
    
    func loadItineraries() {
        savedItineraries = ItineraryStorageManager.shared.getAllItineraries()
        myTripsScreen.labelEmpty.isHidden = !savedItineraries.isEmpty
        myTripsScreen.tableViewItineraries.reloadData()
    }
    
    @objc func onNewTripTapped() {
        let formVC = TripFormViewController()
        navigationController?.pushViewController(formVC, animated: true)
    }
}

extension MyTripsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return savedItineraries.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "itineraries", for: indexPath) as! ItineraryTableCell
        
        let itinerary = savedItineraries[indexPath.row]
        cell.labelName.text = itinerary.name
        cell.labelDestination.text = "📍 \(itinerary.tripDetails.destination)"
        cell.labelDuration.text = "\(itinerary.tripDetails.days)D \(itinerary.tripDetails.nights)N"
        
        let totalItems = itinerary.attractions.count + itinerary.hotels.count + itinerary.restaurants.count
        cell.labelItemCount.text = "✓ \(totalItems) items"
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        cell.labelDate.text = "Saved: \(dateFormatter.string(from: itinerary.dateSaved))"
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let itinerary = savedItineraries[indexPath.row]
        showItineraryDetails(itinerary: itinerary)
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let alert = UIAlertController(
                title: "Delete Trip",
                message: "Are you sure you want to delete this itinerary?",
                preferredStyle: .alert
            )
            
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
                ItineraryStorageManager.shared.deleteItinerary(at: indexPath.row)
                self.loadItineraries()
            })
            
            present(alert, animated: true)
        }
    }
    
    func showItineraryDetails(itinerary: SavedItinerary) {
        let message = """
        Destination: \(itinerary.tripDetails.destination)
        Origin: \(itinerary.tripDetails.origin)
        Duration: \(itinerary.tripDetails.days)D \(itinerary.tripDetails.nights)N
        People: \(itinerary.tripDetails.people)
        
        Attractions: \(itinerary.attractions.count)
        Hotels: \(itinerary.hotels.count)
        Restaurants: \(itinerary.restaurants.count)
        """
        
        let alert = UIAlertController(title: itinerary.name, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
