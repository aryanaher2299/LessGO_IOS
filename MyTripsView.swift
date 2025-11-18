//
//  MyTripsView.swift
//  TravelGuideAI
//

import UIKit

class MyTripsView: UIView {
    
    var tableViewItineraries: UITableView!
    var buttonNewTrip: UIButton!
    var labelEmpty: UILabel!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .white
        
        setupTableViewItineraries()
        setupButtonNewTrip()
        setupLabelEmpty()
        
        initConstraints()
    }
    
    func setupTableViewItineraries() {
        tableViewItineraries = UITableView()
        tableViewItineraries.register(ItineraryTableCell.self, forCellReuseIdentifier: "itineraries")
        tableViewItineraries.separatorStyle = .none
        tableViewItineraries.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(tableViewItineraries)
    }
    
    func setupButtonNewTrip() {
        buttonNewTrip = UIButton(type: .system)
        buttonNewTrip.setTitle("+ New Trip", for: .normal)
        buttonNewTrip.titleLabel?.font = .boldSystemFont(ofSize: 18)
        buttonNewTrip.backgroundColor = UIColor(red: 0.94, green: 0.53, blue: 0, alpha: 1)
        buttonNewTrip.setTitleColor(.white, for: .normal)
        buttonNewTrip.layer.cornerRadius = 8
        buttonNewTrip.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(buttonNewTrip)
    }
    
    func setupLabelEmpty() {
        labelEmpty = UILabel()
        labelEmpty.text = "No saved trips yet.\nTap '+ New Trip' to start planning!"
        labelEmpty.textAlignment = .center
        labelEmpty.textColor = .gray
        labelEmpty.numberOfLines = 0
        labelEmpty.isHidden = true
        labelEmpty.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(labelEmpty)
    }
    
    func initConstraints() {
        NSLayoutConstraint.activate([
            tableViewItineraries.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor),
            tableViewItineraries.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor),
            tableViewItineraries.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor),
            tableViewItineraries.bottomAnchor.constraint(equalTo: buttonNewTrip.topAnchor, constant: -16),
            
            buttonNewTrip.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            buttonNewTrip.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            buttonNewTrip.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            buttonNewTrip.heightAnchor.constraint(equalToConstant: 50),
            
            labelEmpty.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            labelEmpty.centerYAnchor.constraint(equalTo: self.centerYAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
