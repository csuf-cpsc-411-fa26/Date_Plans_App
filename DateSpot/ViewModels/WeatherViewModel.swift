//
//  WeatherAPIService.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/7/26.
//

import Foundation
import Combine

@MainActor
final class WeatherViewModel: ObservableObject {
    
    @Published var weather: Weather?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let apiService = WeatherAPIService()
    
    func loadWeather(
        latitude: Double,
        longitude: Double
    ) async {
        
        isLoading = true
        errorMessage = nil
        weather = nil
        
        defer {
            
            isLoading = false
        }
        
        do {
            
            weather = try await apiService.fetchWeather(
                latitude: latitude,
                longitude: longitude
            )
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
    }
    
}
