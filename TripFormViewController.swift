//
//  TripFormViewController.swift
//  TravelGuideAI
//

import UIKit

class TripFormViewController: UIViewController {
    
    let formScreen = TripFormView()
    var tripDetails = TripDetails()
    
    override func loadView() {
        view = formScreen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Plan Trip"
        
        setupMenus()
        setupSteppers()
        setupActions()
        hideKeyboardOnTapOutside()
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Your Trips",
            style: .plain,
            target: self,
            action: #selector(onYourTripsTapped)
        )
    }
    
    @objc func onYourTripsTapped() {
        let myTripsVC = MyTripsViewController()
        navigationController?.pushViewController(myTripsVC, animated: true)
    }
    
    func setupMenus() {
        let travelTypes = ["Solo", "Friends", "Family"]
        var travelTypeActions = [UIAction]()
        for type in travelTypes {
            let action = UIAction(title: type) { _ in
                self.tripDetails.travelType = type
                self.formScreen.buttonTravelType.setTitle(type, for: .normal)
            }
            travelTypeActions.append(action)
        }
        formScreen.buttonTravelType.menu = UIMenu(children: travelTypeActions)
        
        let budgets = ["Budget Friendly", "Mid-range", "Luxury", "No preference"]
        var budgetActions = [UIAction]()
        for budget in budgets {
            let action = UIAction(title: budget) { _ in
                self.tripDetails.budget = budget
                self.formScreen.buttonBudget.setTitle(budget, for: .normal)
            }
            budgetActions.append(action)
        }
        formScreen.buttonBudget.menu = UIMenu(children: budgetActions)
    }
    
    func setupSteppers() {
        formScreen.stepperPeople.addTarget(self, action: #selector(peopleStepperChanged), for: .valueChanged)
        formScreen.stepperDays.addTarget(self, action: #selector(daysStepperChanged), for: .valueChanged)
        formScreen.stepperNights.addTarget(self, action: #selector(nightsStepperChanged), for: .valueChanged)
    }
    
    func setupActions() {
        formScreen.buttonGetAttractions.addTarget(self, action: #selector(onGetAttractionsTapped), for: .touchUpInside)
    }
    
    @objc func peopleStepperChanged() {
        let value = Int(formScreen.stepperPeople.value)
        tripDetails.people = value
        formScreen.labelPeopleCount.text = "\(value)"
    }
    
    @objc func daysStepperChanged() {
        let value = Int(formScreen.stepperDays.value)
        tripDetails.days = value
        formScreen.labelDaysCount.text = "\(value)"
    }
    
    @objc func nightsStepperChanged() {
        let value = Int(formScreen.stepperNights.value)
        tripDetails.nights = value
        formScreen.labelNightsCount.text = "\(value)"
    }
    
    @objc func onGetAttractionsTapped() {
        guard let destination = formScreen.textFieldDestination.text, !destination.isEmpty,
              let origin = formScreen.textFieldOrigin.text, !origin.isEmpty else {
            showAlert(message: "Please enter destination and origin!")
            return
        }
        
        tripDetails.destination = destination
        tripDetails.origin = origin
        tripDetails.dates = formScreen.textFieldDates.text ?? ""
        
        let attractionsVC = AttractionsViewController()
        attractionsVC.tripDetails = tripDetails
        navigationController?.pushViewController(attractionsVC, animated: true)
    }
    
    func hideKeyboardOnTapOutside() {
        let tapRecognizer = UITapGestureRecognizer(target: self, action: #selector(hideKeyboardOnTap))
        tapRecognizer.cancelsTouchesInView = false
        view.addGestureRecognizer(tapRecognizer)
    }
    
    @objc func hideKeyboardOnTap() {
        view.endEditing(true)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
