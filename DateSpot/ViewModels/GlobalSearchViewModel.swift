//
//  GlobalSearchViewModel.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/9/26.
//

import Foundation
import Combine

@MainActor

final class GlobalSearchViewModel: ObservableObject {
    
    @Published var searchText = ""
    @Published var places: [Place] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasSearched = false
    
    private let apiService = PlaceAPIService()
    
    func searchPlaces(
        latitude: Double,
        longitude: Double,
        searchDistance: Double = 5.0
    ) async {
        
        guard !isLoading else {
            return
        }
        
        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard !query.isEmpty else {
            return
        }
        
        isLoading = true
        errorMessage = nil
        places = []
        hasSearched = true
        
        defer {
            isLoading = false
        }
        
        do {
            
            places = try await apiService.searchPlaces(
                query: query,
                latitude: latitude,
                longitude: longitude,
                searchDistance: searchDistance
            )
        } catch {
            
            errorMessage = error.localizedDescription
        }
    }
}
