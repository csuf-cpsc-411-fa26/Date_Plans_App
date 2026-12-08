//
//  ExploreView.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import SwiftUI
import CoreLocation

struct ExploreView: View {
    
    let category: PlaceCategory
    let mode: DateMode
    
    @StateObject private var viewModel = PlaceSearchViewModel()
    
    @StateObject private var locationManager = LocationManager()
    
    @AppStorage("userPreferences")
    private var storedPreferences: Data = Data()
    
    private var preferences: UserPreferences {
        
        if let decodedPreferences = try? JSONDecoder().decode(
            UserPreferences.self,
            from: storedPreferences
            
        ) {
            return decodedPreferences
        }
        
        return UserPreferences()
    }
    
    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                
                //Heading
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text(category.rawValue)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(
                        mode == .couple
                        ? "Discover your next date together."
                        : "Discover your next solo adventure."
                    )
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                }
                
                //Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    
                    TextField(
                        "Search places...",
                        text: $viewModel.searchText
                    )
                }
                
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                //Loading state
                
                    
                if let locationError = locationManager.errorMessage {
                      
                        ContentUnavailableView(
                        "Location Unavailable",
                        systemImage: "location.slash",
                        description: Text(locationError)
                        
                    )
                        
                        Button("Try Again") {
                            locationManager.requestLocation()
                        }
                        .buttonStyle(.borderedProminent)
                    
                    //Error state
                } else if locationManager.location == nil {
                    
                    ProgressView("Finding your location...")
                        .frame(maxWidth: .infinity)
                        .padding(40)
                    
                //Places loading state
                } else if viewModel.isLoading {
                    
                    ProgressView ("Finding places...")
                        .frame(maxWidth: .infinity)
                        .padding(40)
                    
                    //Places error state
                } else if let error = viewModel.errorMessage {
                    
                    VStack(spacing: 15) {
                        
                        Image(systemName: "wifi.exclamationmark")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        
                        Text("Unable to load places")
                            .font(.headline)
                        
                        Text(error)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Button("Try Again") {
                            Task {
                                await loadPlaces()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    
                    .frame(maxWidth: .infinity)
                    .padding()
                    
                    
                    //Empty state
                } else if viewModel.filteredPlaces.isEmpty {
                    
                    ContentUnavailableView(
                        "No Places Found",
                        systemImage: "mappin.slash",
                        description: Text(
                            "Try searching for something else."
                        )
                        
                    )
                    //Success state
                } else {
                    
                    Text("\(viewModel.filteredPlaces.count) places found")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    ForEach(viewModel.filteredPlaces) { place in
                        
                        NavigationLink {
                            PlaceDetailView(place: place)
                        } label: {
                            
                            VStack(alignment: .leading, spacing: 12) {
                                
                                HStack(spacing: 15) {
                                    
                                    Image(systemName: place.category.icon)
                                        .font(.title2)
                                        .foregroundStyle(.pink)
                                        .frame(width: 55, height: 55)
                                        .background(.pink.opacity(0.12))
                                        .clipShape(
                                            RoundedRectangle(cornerRadius: 12)
                                        )
                                    
                                    VStack(alignment: .leading, spacing: 5) {
                                        
                                        Text(place.name)
                                            .font(.headline)
                                        
                                        Text(place.category.rawValue)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                        
                                    }
                                    
                                    Spacer()
                                }
                                
                                Label(
                                    place.address,
                                    systemImage: "mappin.and.ellipse"
                                )
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                
                                Text(place.description)
                                    .font(.subheadline)
                            }
                            
                            .padding()
                            .frame(
                                maxWidth: .infinity,
                                alignment: .leading
                                
                            )
                            .background(Color(.secondarySystemBackground))
                            .clipShape(
                                RoundedRectangle(cornerRadius: 16)
                            )
                            
                        }
                        .buttonStyle(.plain)
                    }
                    
                    }
                    
                }
                    .padding()
            }
            
            .navigationTitle("Explore")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                locationManager.requestLocation()
            }
            .onChange(of: locationManager.location) {
                if locationManager.location != nil {
                    Task {
                        await loadPlaces()
                    }
                }
            }
        }
        
        private func loadPlaces() async {
            
            
            guard let location = locationManager.location else {
                locationManager.requestLocation()
                return
            }
            
            await viewModel.searchPlaces(
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude,
                category: category,
                searchDistance: preferences.searchDistance
            )
        }
    }
    
    #Preview {
        NavigationStack {
            ExploreView(
                category: .restaurant,
                mode: .couple
            )
        }
        .environmentObject(SavedPlacesViewModel())
    }


