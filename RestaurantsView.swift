//
//  RestaurantsView.swift
//  TravelGuideAI
//

import UIKit

class RestaurantsView: UIView {
    
    var tableViewRestaurants: UITableView!
    var buttonPrevious: UIButton!
    var buttonSaveItinerary: UIButton!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .white
        
        setupTableViewRestaurants()
        setupButtonPrevious()
        setupButtonSaveItinerary()
        
        initConstraints()
    }
    
    func setupTableViewRestaurants() {
        tableViewRestaurants = UITableView()
        tableViewRestaurants.register(RestaurantTableCell.self, forCellReuseIdentifier: "restaurants")
        tableViewRestaurants.separatorStyle = .none
        tableViewRestaurants.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(tableViewRestaurants)
    }
    
    func setupButtonPrevious() {
        buttonPrevious = UIButton(type: .system)
        buttonPrevious.setTitle("← Previous", for: .normal)
        buttonPrevious.titleLabel?.font = .boldSystemFont(ofSize: 16)
        buttonPrevious.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(buttonPrevious)
    }
    
    func setupButtonSaveItinerary() {
        buttonSaveItinerary = UIButton(type: .system)
        buttonSaveItinerary.setTitle("Save Itinerary", for: .normal)
        buttonSaveItinerary.titleLabel?.font = .boldSystemFont(ofSize: 18)
        buttonSaveItinerary.backgroundColor = UIColor(red: 0.2, green: 0.7, blue: 0.3, alpha: 1)
        buttonSaveItinerary.setTitleColor(.white, for: .normal)
        buttonSaveItinerary.layer.cornerRadius = 8
        buttonSaveItinerary.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(buttonSaveItinerary)
    }
    
    func initConstraints() {
        NSLayoutConstraint.activate([
            tableViewRestaurants.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor),
            tableViewRestaurants.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor),
            tableViewRestaurants.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor),
            tableViewRestaurants.bottomAnchor.constraint(equalTo: buttonPrevious.topAnchor, constant: -8),
            
            buttonPrevious.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            buttonPrevious.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            buttonPrevious.widthAnchor.constraint(equalToConstant: 120),
            buttonPrevious.heightAnchor.constraint(equalToConstant: 50),
            
            buttonSaveItinerary.leadingAnchor.constraint(equalTo: buttonPrevious.trailingAnchor, constant: 8),
            buttonSaveItinerary.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            buttonSaveItinerary.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            buttonSaveItinerary.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
