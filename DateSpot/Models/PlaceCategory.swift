//
//  PlaceCategory.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import Foundation

enum PlaceCategory: String, CaseIterable, Identifiable, Codable {
    case restaurant = "Restaurants"
    case cafe = "Cafes"
    case activities = "Activities"
    case outdoors = "Outdoor Spots"
    case entertainment = "Entertainment"
    case general = "Other Places"
    
    var id: String {
        rawValue
    }
    
    var icon: String {
        switch self {
        case .restaurant:
            return "fork.knife"
        case .cafe:
            return "cup.and.saucer"
        case .activities:
            return "figure.walk"
        case .outdoors:
            return "leaf"
        case .entertainment:
            return "film"
        case .general:
            return "mappin.and.ellipse"
        }
    }
    
    static var exploreCategories: [PlaceCategory] {
        allCases.filter{ $0 != .general}
    }
}
