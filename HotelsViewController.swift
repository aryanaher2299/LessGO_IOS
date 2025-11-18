//
//  HotelsViewController.swift
//  TravelGuideAI
//

import UIKit

class HotelsViewController: UIViewController {
    
    let hotelsScreen = HotelsView()
    var tripDetails: TripDetails!
    var selectedAttractions = [Attraction]()
    var hotels = [Hotel]()
    var selectedHotels = [Hotel]()
    
    override func loadView() {
        view = hotelsScreen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Select Hotels"
        
        hotels = DummyData.hotels
        
        hotelsScreen.tableViewHotels.delegate = self
        hotelsScreen.tableViewHotels.dataSource = self
        
        hotelsScreen.buttonPrevious.addTarget(self, action: #selector(onPreviousTapped), for: .touchUpInside)
        hotelsScreen.buttonNext.addTarget(self, action: #selector(onNextTapped), for: .touchUpInside)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Regenerate", style: .plain, target: self, action: #selector(onRegenerateTapped))
    }
    
    @objc func onRegenerateTapped() {
        showAlert(message: "Regenerate will fetch new hotels from API")
    }
    
    @objc func onPreviousTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func onNextTapped() {
        let restaurantsVC = RestaurantsViewController()
        restaurantsVC.tripDetails = tripDetails
        restaurantsVC.selectedAttractions = selectedAttractions
        restaurantsVC.selectedHotels = selectedHotels
        navigationController?.pushViewController(restaurantsVC, animated: true)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Info", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension HotelsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return hotels.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "hotels", for: indexPath) as! HotelTableCell
        
        let hotel = hotels[indexPath.row]
        cell.labelName.text = hotel.name
        cell.labelRating.text = "⭐ \(hotel.rating)"
        cell.labelPrice.text = "\(hotel.priceRange) · \(hotel.costPerNight)/night"
        cell.labelLocation.text = "📍 \(hotel.location)"
        
        let isSelected = selectedHotels.contains { $0.name == hotel.name }
        cell.buttonAddToPlanner.setTitle(isSelected ? "✓ Added" : "Add to Planner", for: .normal)
        cell.buttonAddToPlanner.tag = indexPath.row
        cell.buttonAddToPlanner.addTarget(self, action: #selector(onAddToPlannerTapped(_:)), for: .touchUpInside)
        
        return cell
    }
    
    @objc func onAddToPlannerTapped(_ sender: UIButton) {
        let index = sender.tag
        var hotel = hotels[index]
        
        if let selectedIndex = selectedHotels.firstIndex(where: { $0.name == hotel.name }) {
            selectedHotels.remove(at: selectedIndex)
        } else {
            hotel.isSelected = true
            selectedHotels.append(hotel)
        }
        
        hotelsScreen.tableViewHotels.reloadData()
    }
}
