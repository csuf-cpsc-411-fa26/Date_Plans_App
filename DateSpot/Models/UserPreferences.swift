//
//  UserPreferences.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import Foundation

enum BudgetLevel: String, CaseIterable, Identifiable, Codable {
    
    case affordable = "Budget-Friendly"
    case moderate = "Moderate"
    case flexible = "Flexible"
    
    var id: String {
        
        rawValue
    }
    
    var symbol: String {
        switch self {
        case .affordable:
            return "$"
        case .moderate:
            return "$$"
        case .flexible:
            return "$$$"
        }
    }
}

struct UserPreferences: Codable {
    
    var preferredMode: DateMode = .couple
    
    var budget: BudgetLevel = .moderate
    
    var searchDistance: Double = 5
    
    var preferredCategories: Set<PlaceCategory> = [
        .restaurant,
        .outdoors
    ]
}
