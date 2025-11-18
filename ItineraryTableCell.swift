//
//  ItineraryTableCell.swift
//  TravelGuideAI
//

import UIKit

class ItineraryTableCell: UITableViewCell {
    
    var wrapperCellView: UIView!
    var labelName: UILabel!
    var labelDestination: UILabel!
    var labelDuration: UILabel!
    var labelItemCount: UILabel!
    var labelDate: UILabel!
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setupWrapperCellView()
        setupLabelName()
        setupLabelDestination()
        setupLabelDuration()
        setupLabelItemCount()
        setupLabelDate()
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
    
    func setupLabelDestination() {
        labelDestination = UILabel()
        labelDestination.font = UIFont.systemFont(ofSize: 14)
        labelDestination.textColor = .gray
        labelDestination.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelDestination)
    }
    
    func setupLabelDuration() {
        labelDuration = UILabel()
        labelDuration.font = UIFont.systemFont(ofSize: 14)
        labelDuration.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelDuration)
    }
    
    func setupLabelItemCount() {
        labelItemCount = UILabel()
        labelItemCount.font = UIFont.systemFont(ofSize: 14)
        labelItemCount.textColor = UIColor(red: 0.94, green: 0.53, blue: 0, alpha: 1)
        labelItemCount.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelItemCount)
    }
    
    func setupLabelDate() {
        labelDate = UILabel()
        labelDate.font = UIFont.systemFont(ofSize: 12)
        labelDate.textColor = .lightGray
        labelDate.translatesAutoresizingMaskIntoConstraints = false
        wrapperCellView.addSubview(labelDate)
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
            
            labelDestination.topAnchor.constraint(equalTo: labelName.bottomAnchor, constant: 4),
            labelDestination.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            labelDestination.trailingAnchor.constraint(equalTo: labelName.trailingAnchor),
            
            labelDuration.topAnchor.constraint(equalTo: labelDestination.bottomAnchor, constant: 8),
            labelDuration.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            
            labelItemCount.centerYAnchor.constraint(equalTo: labelDuration.centerYAnchor),
            labelItemCount.leadingAnchor.constraint(equalTo: labelDuration.trailingAnchor, constant: 16),
            
            labelDate.topAnchor.constraint(equalTo: labelDuration.bottomAnchor, constant: 8),
            labelDate.leadingAnchor.constraint(equalTo: labelName.leadingAnchor),
            labelDate.trailingAnchor.constraint(equalTo: labelName.trailingAnchor),
            labelDate.bottomAnchor.constraint(equalTo: wrapperCellView.bottomAnchor, constant: -12)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
