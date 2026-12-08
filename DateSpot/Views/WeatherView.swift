//
//  WeatherView.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/7/26.
//

import SwiftUI

struct WeatherView: View {
    
    @ObservedObject var viewModel : WeatherViewModel
    
    var body: some View {
        
        VStack(alignment: .leading, spacing:16) {
            
            Text("Weather Near You")
                .font(.headline)
            
            if viewModel.isLoading {
                
                ProgressView("Loading weather...")
                    .frame(maxWidth: .infinity)
                
            } else if let error = viewModel.errorMessage {
                
                Text("Weather unavailable")
                    .font(.headline)
                
                Text(error)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
            } else if let weather = viewModel.weather {
                
                HStack {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("\(weather.temperature, specifier: "%.0f)")°F")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        
                        Text(weatherDescription(weather.weatherCode))
                            .foregroundStyle(.secondary)
                    }
                    
                    Spacer()
                    
                    Image(systemName: weatherIcon(weather.weatherCode))
                        .font(.system(size: 45))
                        .foregroundStyle(.orange)
                }
                
                Divider()
                
                HStack {
                    
                    Label(
                        "\(weather.windSpeed, specifier: "%.0f") mph", systemImage: "wind"
                    )
                    
                    Spacer()
                    
                    Label(
                        "\(weather.precipitation, specifier: "%.2f") in", systemImage: "drop.fill"
                    )
                        
                }
                .font(.subheadline)
                
                Divider()
                
                Label(
                    dateRecommendation(weather),
                    systemImage: "heart.fill"
                )
                .font(.subheadline)
                .foregroundStyle(.pink)
                
            } else {
                
                Text("Waiting for weather information...")
                    .foregroundStyle(.secondary)
            }
        }
        
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    private func weatherDescription(_ code: Int) -> String {
        
        switch code {
        case 0:
            return "Clear Sky"
        case 1...2:
            return "Partly Cloudy"
        case 3:
            return "Overcast"
        case 45, 48:
            return "Foggy"
        case 51...57:
            return "Drizzle"
        case 61...67, 80...82:
            return "Rainy"
        case 71...77, 85, 86:
            return "Snowy"
        case 95...99:
            return "Thunderstorms"
        default:
            return "Unknown Conditions"
        }
    }
    
    private func weatherIcon(_ code: Int) -> String {
        
        switch code {
            
        case 0:
            return "sun.max.fill"
        case 1...2:
            return "cloud.sun.fill"
        case 3:
            return "cloud.fill"
        case 45, 48:
            return "cloud.fog.fill"
        case 51...57:
            return "cloud.drizzle.fill"
        case 61...67, 80...82:
            return "cloud.rain.fill"
        case 71...77, 85, 86:
            return "cloud.snow.fill"
        case 95...99:
            return "cloud.bolt.rain.fill"
        default:
            return "questionmark.circle"
        }
    }
    
    private func dateRecommendation(_ weather: Weather) -> String {
        
        if weather.weatherCode >= 45
            || weather.precipitation > 0
            || weather.temperature < 55
            || weather.temperature > 90
            || weather.windSpeed > 25 {
            
            return "Consider an indoor date today!"
        }
        
        return "Great weather for an outdoor date!"
    
    }
}

#Preview {
    WeatherView(viewModel: WeatherViewModel())
        .padding()
}
