//
//  AttractionsViewController.swift
//  TravelGuideAI
//

import UIKit

class AttractionsViewController: UIViewController {
    
    let attractionsScreen = AttractionsView()
    var tripDetails: TripDetails!
    var attractions = [Attraction]()
    var selectedAttractions = [Attraction]()
    
    override func loadView() {
        view = attractionsScreen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Select Attractions"
        
        attractions = DummyData.attractions
        
        attractionsScreen.tableViewAttractions.delegate = self
        attractionsScreen.tableViewAttractions.dataSource = self
        
        attractionsScreen.buttonNext.addTarget(self, action: #selector(onNextTapped), for: .touchUpInside)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Regenerate", style: .plain, target: self, action: #selector(onRegenerateTapped))
    }
    
    @objc func onRegenerateTapped() {
        showAlert(message: "Regenerate will fetch new attractions from API")
    }
    
    @objc func onNextTapped() {
        let hotelsVC = HotelsViewController()
        hotelsVC.tripDetails = tripDetails
        hotelsVC.selectedAttractions = selectedAttractions
        navigationController?.pushViewController(hotelsVC, animated: true)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Info", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension AttractionsViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return attractions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "attractions", for: indexPath) as! AttractionTableCell
        
        let attraction = attractions[indexPath.row]
        cell.labelName.text = attraction.name
        cell.labelLocation.text = "📍 \(attraction.location)"
        cell.labelDescription.text = attraction.description
        
        if attraction.importance == "must see" {
            cell.labelImportance.text = "Must See"
            cell.labelImportance.backgroundColor = UIColor(red: 0.2, green: 0.8, blue: 0.4, alpha: 0.2)
            cell.labelImportance.textColor = UIColor(red: 0, green: 0.6, blue: 0.2, alpha: 1)
        } else {
            cell.labelImportance.text = "Optional"
            cell.labelImportance.backgroundColor = UIColor(red: 1, green: 0.8, blue: 0, alpha: 0.2)
            cell.labelImportance.textColor = UIColor(red: 0.8, green: 0.5, blue: 0, alpha: 1)
        }
        
        let isSelected = selectedAttractions.contains { $0.name == attraction.name }
        cell.buttonAddToPlanner.setTitle(isSelected ? "✓ Added" : "Add to Planner", for: .normal)
        cell.buttonAddToPlanner.tag = indexPath.row
        cell.buttonAddToPlanner.addTarget(self, action: #selector(onAddToPlannerTapped(_:)), for: .touchUpInside)
        
        return cell
    }
    
    @objc func onAddToPlannerTapped(_ sender: UIButton) {
        let index = sender.tag
        var attraction = attractions[index]
        
        if let selectedIndex = selectedAttractions.firstIndex(where: { $0.name == attraction.name }) {
            selectedAttractions.remove(at: selectedIndex)
        } else {
            attraction.isSelected = true
            selectedAttractions.append(attraction)
        }
        
        attractionsScreen.tableViewAttractions.reloadData()
    }
}
