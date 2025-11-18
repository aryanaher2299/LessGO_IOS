//
//  TripFormView.swift
//  TravelGuideAI
//

import UIKit

class TripFormView: UIView {
    
    var contentWrapper: UIScrollView!
    var labelTitle: UILabel!
    var textFieldDestination: UITextField!
    var textFieldOrigin: UITextField!
    var textFieldDates: UITextField!
    var labelPeople: UILabel!
    var stepperPeople: UIStepper!
    var labelPeopleCount: UILabel!
    var labelDays: UILabel!
    var stepperDays: UIStepper!
    var labelDaysCount: UILabel!
    var labelNights: UILabel!
    var stepperNights: UIStepper!
    var labelNightsCount: UILabel!
    var labelTravelType: UILabel!
    var buttonTravelType: UIButton!
    var labelBudget: UILabel!
    var buttonBudget: UIButton!
    var buttonGetAttractions: UIButton!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .white
        
        setupContentWrapper()
        setupLabelTitle()
        setupTextFieldDestination()
        setupTextFieldOrigin()
        setupTextFieldDates()
        setupPeopleStepper()
        setupDaysStepper()
        setupNightsStepper()
        setupTravelTypeButton()
        setupBudgetButton()
        setupButtonGetAttractions()
        
        initConstraints()
    }
    
    func setupContentWrapper() {
        contentWrapper = UIScrollView()
        contentWrapper.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(contentWrapper)
    }
    
    func setupLabelTitle() {
        labelTitle = UILabel()
        labelTitle.text = "Plan Your Trip"
        labelTitle.font = UIFont.boldSystemFont(ofSize: 28)
        labelTitle.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelTitle)
    }
    
    func setupTextFieldDestination() {
        textFieldDestination = UITextField()
        textFieldDestination.placeholder = "Destination"
        textFieldDestination.borderStyle = .roundedRect
        textFieldDestination.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(textFieldDestination)
    }
    
    func setupTextFieldOrigin() {
        textFieldOrigin = UITextField()
        textFieldOrigin.placeholder = "Origin"
        textFieldOrigin.borderStyle = .roundedRect
        textFieldOrigin.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(textFieldOrigin)
    }
    
    func setupTextFieldDates() {
        textFieldDates = UITextField()
        textFieldDates.placeholder = "Dates (Optional)"
        textFieldDates.borderStyle = .roundedRect
        textFieldDates.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(textFieldDates)
    }
    
    func setupPeopleStepper() {
        labelPeople = UILabel()
        labelPeople.text = "People:"
        labelPeople.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelPeople)
        
        stepperPeople = UIStepper()
        stepperPeople.minimumValue = 1
        stepperPeople.value = 1
        stepperPeople.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(stepperPeople)
        
        labelPeopleCount = UILabel()
        labelPeopleCount.text = "1"
        labelPeopleCount.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelPeopleCount)
    }
    
    func setupDaysStepper() {
        labelDays = UILabel()
        labelDays.text = "Days:"
        labelDays.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelDays)
        
        stepperDays = UIStepper()
        stepperDays.minimumValue = 1
        stepperDays.value = 1
        stepperDays.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(stepperDays)
        
        labelDaysCount = UILabel()
        labelDaysCount.text = "1"
        labelDaysCount.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelDaysCount)
    }
    
    func setupNightsStepper() {
        labelNights = UILabel()
        labelNights.text = "Nights:"
        labelNights.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelNights)
        
        stepperNights = UIStepper()
        stepperNights.minimumValue = 1
        stepperNights.value = 1
        stepperNights.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(stepperNights)
        
        labelNightsCount = UILabel()
        labelNightsCount.text = "1"
        labelNightsCount.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelNightsCount)
    }
    
    func setupTravelTypeButton() {
        labelTravelType = UILabel()
        labelTravelType.text = "Travel Type:"
        labelTravelType.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelTravelType)
        
        buttonTravelType = UIButton(type: .system)
        buttonTravelType.setTitle("Solo", for: .normal)
        buttonTravelType.showsMenuAsPrimaryAction = true
        buttonTravelType.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(buttonTravelType)
    }
    
    func setupBudgetButton() {
        labelBudget = UILabel()
        labelBudget.text = "Budget:"
        labelBudget.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(labelBudget)
        
        buttonBudget = UIButton(type: .system)
        buttonBudget.setTitle("Mid-range", for: .normal)
        buttonBudget.showsMenuAsPrimaryAction = true
        buttonBudget.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(buttonBudget)
    }
    
    func setupButtonGetAttractions() {
        buttonGetAttractions = UIButton(type: .system)
        buttonGetAttractions.setTitle("Get Attractions", for: .normal)
        buttonGetAttractions.titleLabel?.font = .boldSystemFont(ofSize: 18)
        buttonGetAttractions.backgroundColor = UIColor(red: 0.94, green: 0.53, blue: 0, alpha: 1)
        buttonGetAttractions.setTitleColor(.white, for: .normal)
        buttonGetAttractions.layer.cornerRadius = 8
        buttonGetAttractions.translatesAutoresizingMaskIntoConstraints = false
        contentWrapper.addSubview(buttonGetAttractions)
    }
    
    func initConstraints() {
        NSLayoutConstraint.activate([
            contentWrapper.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor),
            contentWrapper.leadingAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leadingAnchor),
            contentWrapper.widthAnchor.constraint(equalTo: self.safeAreaLayoutGuide.widthAnchor),
            contentWrapper.heightAnchor.constraint(equalTo: self.safeAreaLayoutGuide.heightAnchor),
            
            labelTitle.topAnchor.constraint(equalTo: contentWrapper.topAnchor, constant: 16),
            labelTitle.centerXAnchor.constraint(equalTo: contentWrapper.centerXAnchor),
            
            textFieldDestination.topAnchor.constraint(equalTo: labelTitle.bottomAnchor, constant: 24),
            textFieldDestination.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16),
            textFieldDestination.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -16),
            
            textFieldOrigin.topAnchor.constraint(equalTo: textFieldDestination.bottomAnchor, constant: 12),
            textFieldOrigin.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            textFieldOrigin.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            
            textFieldDates.topAnchor.constraint(equalTo: textFieldOrigin.bottomAnchor, constant: 12),
            textFieldDates.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            textFieldDates.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            
            labelPeople.topAnchor.constraint(equalTo: textFieldDates.bottomAnchor, constant: 20),
            labelPeople.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            
            stepperPeople.centerYAnchor.constraint(equalTo: labelPeople.centerYAnchor),
            stepperPeople.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            
            labelPeopleCount.centerYAnchor.constraint(equalTo: labelPeople.centerYAnchor),
            labelPeopleCount.trailingAnchor.constraint(equalTo: stepperPeople.leadingAnchor, constant: -12),
            
            labelDays.topAnchor.constraint(equalTo: labelPeople.bottomAnchor, constant: 16),
            labelDays.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            
            stepperDays.centerYAnchor.constraint(equalTo: labelDays.centerYAnchor),
            stepperDays.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            
            labelDaysCount.centerYAnchor.constraint(equalTo: labelDays.centerYAnchor),
            labelDaysCount.trailingAnchor.constraint(equalTo: stepperDays.leadingAnchor, constant: -12),
            
            labelNights.topAnchor.constraint(equalTo: labelDays.bottomAnchor, constant: 16),
            labelNights.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            
            stepperNights.centerYAnchor.constraint(equalTo: labelNights.centerYAnchor),
            stepperNights.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            
            labelNightsCount.centerYAnchor.constraint(equalTo: labelNights.centerYAnchor),
            labelNightsCount.trailingAnchor.constraint(equalTo: stepperNights.leadingAnchor, constant: -12),
            
            labelTravelType.topAnchor.constraint(equalTo: labelNights.bottomAnchor, constant: 20),
            labelTravelType.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            
            buttonTravelType.centerYAnchor.constraint(equalTo: labelTravelType.centerYAnchor),
            buttonTravelType.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            
            labelBudget.topAnchor.constraint(equalTo: labelTravelType.bottomAnchor, constant: 16),
            labelBudget.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            
            buttonBudget.centerYAnchor.constraint(equalTo: labelBudget.centerYAnchor),
            buttonBudget.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            
            buttonGetAttractions.topAnchor.constraint(equalTo: labelBudget.bottomAnchor, constant: 32),
            buttonGetAttractions.leadingAnchor.constraint(equalTo: textFieldDestination.leadingAnchor),
            buttonGetAttractions.trailingAnchor.constraint(equalTo: textFieldDestination.trailingAnchor),
            buttonGetAttractions.heightAnchor.constraint(equalToConstant: 50),
            buttonGetAttractions.bottomAnchor.constraint(equalTo: contentWrapper.bottomAnchor, constant: -20)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
