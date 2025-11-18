//
//  RestaurantTableCell.swift
//  TravelGuideAI
//

import UIKit

class RestaurantTableCell: UITableViewCell {
    
    var wrapperCellView: UIView!
    var labelName: UILabel!
    var labelCuisine: UILabel!
    var labelRating: UILabel!
    var labelPrice: UILabel!
    var labelLocation: UILabel!
    var buttonAddToPlanner: UIButton!
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupWrapperCellView()
        setupLabelName()
        setupLabelCuisine()
        setupLabelRating()
        setupLabelPrice()
        setupLabelLocation()
        setupButtonAddToPlanner()
        initConstraints()
    }
    
    func setupWrapperCellView() {
        wrapperCellView = UIView()
        wrapperCellView.backgroundColor = .white
        wrapperCellView.layer.cornerRadius = 10
        wrapperCellView.layer.shadowColor = UIColor.gray.cgColor
        wrapperCellView.layer.shadowOffset = .zero
        wrapperCellView.layer.shadowRadius = 4
        wrapperCellView.layer.shadowOpacity = 0.3
        wrapperCellView.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(wrapperCellView)
    }
    
    func setupLabelName() {
        labelName = UILabel()
        labelName.font = UIFont.boldSystemFont(ofSize: 18)
        labelName.numberOfLines = 0
        labelName.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelName)
    }
    
    func setupLabelCuisine() {
        labelCuisine = UILabel()
        labelCuisine.font = UIFont.systemFont(ofSize: 14)
        labelCuisine.textColor = .darkGray
        labelCuisine.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelCuisine)
    }
    
    func setupLabelRating() {
        labelRating = UILabel()
        labelRating.font = UIFont.systemFont(ofSize: 14)
        labelRating.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelRating)
    }
    
    func setupLabelPrice() {
        labelPrice = UILabel()
        labelPrice.font = UIFont.systemFont(ofSize: 14)
        labelPrice.textColor = UIColor(red: 0.94, green: 0.53, blue: 0, alpha: 1)
        labelPrice.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelPrice)
    }
    
    func setupLabelLocation() {
        labelLocation = UILabel()
        labelLocation.font = UIFont.systemFont(ofSize: 14)
        labelLocation.textColor = .gray
        labelLocation.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelLocation)
    }
    
    func setupButtonAddToPlanner() {
        buttonAddToPlanner = UIButton(type: .system)
        buttonAddToPlanner.setTitle("Add to Planner", for: .normal)
        buttonAddToPlanner.titleLabel?.font = .boldSystemFont(ofSize: 14)
        buttonAddToPlanner.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(buttonAddToPlanner)
    }
    
    func initConstraints() {
        NSLayoutConstraint.activate([
            wrapperCellView.topAnchor.constraint(equalTo: self.topAnchor, constant: 8),
            wrapperCellView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            wrapperCellView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            wrapperCellView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -8),
            
            labelName.topAnchor.constraint(equalTo: wrapperCellView.topAnchor, constant: 12),
            labelName.leadingAnchor.constraint(equalTo: wrapperCellView.leadingAnchor, constant: 12),
            labelName.trailingAnchor.constraint(equalTo: wrapperCellView.trailingAnchor, constant: -12),
            
            labelCuisine.topAnchor.constraint(equalTo: labelName.bottomAnchor, constant: 4),
            labelCuisine.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            
            labelRating.topAnchor.constraint(equalTo: labelCuisine.bottomAnchor, constant: 8),
            labelRating.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            
            labelPrice.centerYAnchor.constraint(equalTo: labelRating.centerYAnchor),
            labelPrice.leadingAnchor.constraint(equalTo: labelRating.trailingAnchor, constant: 12),
            
            labelLocation.topAnchor.constraint(equalTo: labelRating.bottomAnchor, constant: 4),
            labelLocation.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            labelLocation.trailingAnchor.constraint(equalTo: labelName.trailingAnchor),
            
            buttonAddToPlanner.topAnchor.constraint(equalTo: labelLocation.bottomAnchor, constant: 12),
            buttonAddToPlanner.trailingAnchor.constraint(equalTo: wrapperCellView.trailingAnchor, constant: -12),
            buttonAddToPlanner.bottomAnchor.constraint(equalTo: wrapperCellView.bottomAnchor, constant: -12)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
