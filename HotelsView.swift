//
//  HotelsView.swift
//  TravelGuideAI
//

import UIKit

class HotelsView: UIView {
    
    var tableViewHotels: UITableView!
    var buttonPrevious: UIButton!
    var buttonNext: UIButton!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .white
        
        setupTableViewHotels()
        setupButtonPrevious()
        setupButtonNext()
        
        initConstraints()
    }
    
    func setupTableViewHotels() {
        tableViewHotels = UITableView()
        tableViewHotels.register(HotelTableCell.self, forCellReuseIdentifier: "hotels")
        tableViewHotels.separatorStyle = .none
        tableViewHotels.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(tableViewHotels)
    }
    
    func setupButtonPrevious() {
        buttonPrevious = UIButton(type: .system)
        buttonPrevious.setTitle("← Previous", for: .normal)
        buttonPrevious.titleLabel?.font = .boldSystemFont(ofSize: 16)
        buttonPrevious.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(buttonPrevious)
    }
    
    func setupButtonNext() {
        buttonNext = UIButton(type: .system)
        buttonNext.setTitle("Next: Restaurants →", for: .normal)
        buttonNext.titleLabel?.font = .boldSystemFont(ofSize: 18)
        buttonNext.backgroundColor = UIColor(red: 0.94, green: 0.53, blue: 0, alpha: 1)
        buttonNext.setTitleColor(.white, for: .normal)
        buttonNext.layer.cornerRadius = 8
        buttonNext.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(buttonNext)
    }
    
    func initConstraints() {
        NSLayoutConstraint.activate([
            tableViewHotels.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor),
            tableViewHotels.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor),
            tableViewHotels.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor),
            tableViewHotels.bottomAnchor.constraint(equalTo: buttonPrevious.topAnchor, constant: -8),
            
            buttonPrevious.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            buttonPrevious.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            buttonPrevious.widthAnchor.constraint(equalToConstant: 120),
            buttonPrevious.heightAnchor.constraint(equalToConstant: 50),
            
            buttonNext.leadingAnchor.constraint(equalTo: buttonPrevious.trailingAnchor, constant: 8),
            buttonNext.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            buttonNext.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            buttonNext.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
