//
//  WeatherAPIService.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/7/26.
//

import Foundation

@MainActor
final class WeatherAPIService {
    
    func fetchWeather(
        latitude: Double,
        longitude: Double
    ) async throws -> Weather {
        
        var components = URLComponents(
            string: "https://api.open-meteo.com/v1/forecast"
        )
        
        components?.queryItems = [
            URLQueryItem(
                name: "latitude",
                value: String(latitude)
            ),
            URLQueryItem(
                name: "longitude",
                value: String(longitude)
            ),
            URLQueryItem(
                name: "current",
                value: "temperature_2m,weather_code,wind_speed_10m,precipitation"
            ),
            URLQueryItem(
                name: "temperature_unit",
                value: "fahrenheit"
            ),
            URLQueryItem(
                name: "wind_speed_unit",
                value: "mph"
            ),
            URLQueryItem(
                name: "precipitation_unit",
                value: "inch"
            )
        ]
        
        guard let url = components?.url else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url
        )
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
            
        }
        
        let weatherResponse = try JSONDecoder().decode(
            WeatherResponse.self,
            from: data
        )
        
        return weatherResponse.current
    }
}
