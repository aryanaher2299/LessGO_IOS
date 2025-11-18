//
//  AttractionTableCell.swift
//  TravelGuideAI
//

import UIKit

class AttractionTableCell: UITableViewCell {
    
    var wrapperCellView: UIView!
    var labelName: UILabel!
    var labelLocation: UILabel!
    var labelDescription: UILabel!
    var labelImportance: UILabel!
    var buttonAddToPlanner: UIButton!
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupWrapperCellView()
        setupLabelName()
        setupLabelLocation()
        setupLabelDescription()
        setupLabelImportance()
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
    
    func setupLabelLocation() {
        labelLocation = UILabel()
        labelLocation.font = UIFont.systemFont(ofSize: 14)
        labelLocation.textColor = .gray
        labelLocation.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelLocation)
    }
    
    func setupLabelDescription() {
        labelDescription = UILabel()
        labelDescription.font = UIFont.systemFont(ofSize: 14)
        labelDescription.numberOfLines = 0
        labelDescription.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelDescription)
    }
    
    func setupLabelImportance() {
        labelImportance = UILabel()
        labelImportance.font = UIFont.systemFont(ofSize: 12)
        labelImportance.textAlignment = .center
        labelImportance.layer.cornerRadius = 4
        labelImportance.clipsToBounds = true
        labelImportance.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelImportance)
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
            
            labelLocation.topAnchor.constraint(equalTo: labelName.bottomAnchor, constant: 4),
            labelLocation.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            labelLocation.trailingAnchor.constraint(equalTo: labelName.trailingAnchor),
            
            labelDescription.topAnchor.constraint(equalTo: labelLocation.bottomAnchor, constant: 8),
            labelDescription.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            labelDescription.trailingAnchor.constraint(equalTo: labelName.trailingAnchor),
            
            labelImportance.topAnchor.constraint(equalTo: labelDescription.bottomAnchor, constant: 8),
            labelImportance.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            labelImportance.widthAnchor.constraint(equalToConstant: 150),
            labelImportance.heightAnchor.constraint(equalToConstant: 24),
            
            buttonAddToPlanner.topAnchor.constraint(equalTo: labelImportance.bottomAnchor, constant: 12),
            buttonAddToPlanner.trailingAnchor.constraint(equalTo: wrapperCellView.trailingAnchor, constant: -12),
            buttonAddToPlanner.bottomAnchor.constraint(equalTo: wrapperCellView.bottomAnchor, constant: -12)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
