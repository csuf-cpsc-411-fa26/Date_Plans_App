//
//  UserPreferences.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import Foundation

struct UserPreferences: Codable {

    var preferredMode: DateMode = .couple

    var searchDistance: Double = 5

    var preferredCategories: Set<PlaceCategory> = [
        .restaurant,
        .outdoors
    ]
}
