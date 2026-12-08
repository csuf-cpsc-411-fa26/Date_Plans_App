//
//  Weather.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/7/26.
//

import Foundation

struct WeatherResponse: Codable {
    let current: Weather
}

struct Weather: Codable {
    
    let temperature: Double
    let weatherCode: Int
    let windSpeed: Double
    let precipitation: Double
    
    enum CodingKeys: String, CodingKey {
        case temperature = "temperature_2m"
        case weatherCode = "weather_code"
        case windSpeed = "wind_speed_10m"
        case precipitation
        
    }
}
