//
//  Homeview.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import SwiftUI
import CoreLocation

struct Homeview: View {
    
    @State private var selectedMode: DateMode = .couple
    
    @StateObject private var weatherViewModel = WeatherViewModel()
    
    @StateObject private var locationManager = LocationManager()
    
    @AppStorage("userPreferences")
    private var storedPreferences: Data = Data()
    
    private var preferences: UserPreferences {
        
        if let decodedPreferences = try? JSONDecoder().decode(UserPreferences.self, from: storedPreferences)
        {
            return decodedPreferences
        }
        
        return UserPreferences()
    }
    
    private var orderedCategories: [PlaceCategory] {
        
        let preferred = PlaceCategory.exploreCategories.filter {
            preferences.preferredCategories.contains($0)
        }
        
        let remaining = PlaceCategory.exploreCategories.filter {
            !preferences.preferredCategories.contains($0)
        }
        
        return preferred + remaining
    }
       
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .center, spacing: 8) {
                        Text("Date Spot")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Discover your next adventure!")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                    
                    //Global Search
                    
                    NavigationLink {
                        GlobalSearchView()
                    } label: {
                        
                        HStack(spacing: 12) {
                            
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(.pink)
                            
                            Text("Search for any place...")
                                .foregroundStyle(.secondary)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    .buttonStyle(.plain)
                    
                    
                    VStack(alignment: .center, spacing: 12){
                        Text("Solo or Duo?")
                            .font(.headline)
                        
                        Picker("Date Mode", selection: $selectedMode) {
                            ForEach(DateMode.allCases) {
                                mode in
                                Text(mode.rawValue)
                                    .tag(mode)
                            }
                            
                        }
                        
                        .pickerStyle(.segmented)
                    }
                    
                    if let error = locationManager.errorMessage {
                        
                        VStack(alignment: .leading, spacing: 8) {
                    
                            Text("Weather location unavailable")
                                .font(.headline)
                    
                            Text(error)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                    
                            Button("Try Again") {
                                locationManager.requestLocation()
                            }
                            .foregroundStyle(.pink)
                        }
                
                    } else {
                
                        WeatherView(viewModel: weatherViewModel)
                    }
                    
                    Text("Explore Categories")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    ForEach(orderedCategories) {
                        category in
                        NavigationLink {
                            ExploreView(
                                category: category,
                                mode: selectedMode
                            )
                            
                        } label: {
                            HStack(spacing: 16) {
                                Image(systemName: category.icon)
                                    .font(.title2)
                                    .frame(width: 45)
                                
                                Text(category.rawValue)
                                    .font(.headline)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                            }
                            
                            .padding()
                            .background(
                                Color(.secondarySystemBackground)
                            )
                            .clipShape(
                            RoundedRectangle(cornerRadius: 14)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            
            // saved places button
            .toolbar {
                
                //Preferences button
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink {
                        PreferencesView()
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.title2)
                            .foregroundStyle(.pink)
                    }
                    .accessibilityLabel("Preferences")
                }
                
                //Saved places button
                ToolbarItem(placement: .topBarTrailing) {
                    
                    NavigationLink {
                        SavedPlacesView()
                    } label: {
                        Image(systemName: "heart.fill")
                            .font(.title2)
                            .foregroundStyle(.pink)
                    }
                    .accessibilityLabel("Saved Places")
                    }
                }
            }
        
            .onAppear {
                selectedMode = preferences.preferredMode
            }
        
            .onChange(of: storedPreferences) {
            selectedMode = preferences.preferredMode
            }
        
            .task {
                if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] != "1" {
                    locationManager.requestLocation()
                }
            }
        
            .onChange(of: locationManager.location) {
            
                if let location = locationManager.location {
                
                    Task {
                        await weatherViewModel.loadWeather(
                            latitude: location.coordinate.latitude,
                            longitude: location.coordinate.longitude
                        )
                    }
                }
            }
        }
    
    }

    #Preview {
        Homeview()
            .environmentObject(SavedPlacesViewModel())
}
