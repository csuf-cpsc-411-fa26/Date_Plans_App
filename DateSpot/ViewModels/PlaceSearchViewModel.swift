//
//  PlaceSearchViewModel.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import Combine
import Foundation

@MainActor
final class PlaceSearchViewModel: ObservableObject {
    
    @Published var places: [Place] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var searchText = ""
    
    private let apiService = PlaceAPIService()
    
    var filteredPlaces: [Place] {
        if searchText.isEmpty {
            return places
            
        }
        
        return places.filter { place in
            place.name.localizedStandardContains(searchText)
            || place.address.localizedCaseInsensitiveContains(searchText)
    }
}

func searchPlaces(
    latitude: Double,
    longitude: Double,
    category: PlaceCategory,
    searchDistance: Double = 5.0
) async {
    
    isLoading = true
    errorMessage = nil
    places = []
    
    defer {
        isLoading = false
    }
    
    do {
        places = try await apiService.fetchPlaces(
            latitude: latitude,
            longitude: longitude,
            category: category,
            searchDistance: searchDistance
        )
        
        places.sort {
            $0.name.localizedCaseInsensitiveCompare($1.name)
            == .orderedAscending
        }
    } catch {
        errorMessage = error.localizedDescription
        }
    }
}
