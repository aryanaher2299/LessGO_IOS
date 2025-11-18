//
//  AttractionsView.swift
//  TravelGuideAI
//

import UIKit

class AttractionsView: UIView {
    
    var tableViewAttractions: UITableView!
    var buttonNext: UIButton!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .white
        
        setupTableViewAttractions()
        setupButtonNext()
        
        initConstraints()
    }
    
    func setupTableViewAttractions() {
        tableViewAttractions = UITableView()
        tableViewAttractions.register(AttractionTableCell.self, forCellReuseIdentifier: "attractions")
        tableViewAttractions.separatorStyle = .none
        tableViewAttractions.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(tableViewAttractions)
    }
    
    func setupButtonNext() {
        buttonNext = UIButton(type: .system)
        buttonNext.setTitle("Next: Hotels →", for: .normal)
        buttonNext.titleLabel?.font = .boldSystemFont(ofSize: 18)
        buttonNext.backgroundColor = UIColor(red: 0.94, green: 0.53, blue: 0, alpha: 1)
        buttonNext.setTitleColor(.white, for: .normal)
        buttonNext.layer.cornerRadius = 8
        buttonNext.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(buttonNext)
    }
    
    func initConstraints() {
        NSLayoutConstraint.activate([
            tableViewAttractions.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor),
            tableViewAttractions.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor),
            tableViewAttractions.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor),
            tableViewAttractions.bottomAnchor.constraint(equalTo: buttonNext.topAnchor, constant: -8),
            
            buttonNext.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            buttonNext.trailingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            buttonNext.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            buttonNext.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
