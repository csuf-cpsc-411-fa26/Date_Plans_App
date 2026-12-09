//
//  GlobalSearchView.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/9/26.
//

import SwiftUI
import CoreLocation

struct GlobalSearchView: View {
    
    @StateObject private var viewModel = GlobalSearchViewModel()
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
            
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Find Your Next Date Spot")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Search for restaurants, attractions, activities, amd more. ")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                //Search bar
                
                HStack {
                    
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    
                    TextField(
                        "Search for any place...",
                        text: $viewModel.searchText
                    )
                    .submitLabel(.search)
                    .onSubmit {
                        performSearch()
                    }
                    
                    if !viewModel.searchText.isEmpty {
                        
                        Button {
                            viewModel.searchText = ""
                        } label: {
                            Image(systemName: "xmas.circle.fill")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                //Search Button
                
                Button {
                    performSearch()
                } label: {
                    Text("Search")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundStyle(.white)
                        .backgroundStyle(Color.pink)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(
                    viewModel.searchText.trimmingCharacters(
                        in: .whitespacesAndNewlines
                    ).isEmpty
                    || viewModel.isLoading
                    || locationManager.location == nil
                )
                
                Text("Search radius: \(Int(preferences.searchDistance)) miles")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
            // Search Results
                
                if let error = locationManager.errorMessage {
                    
                    ContentUnavailableView(
                        "Location Unavaiable",
                        systemImage: "location.slash",
                        description: Text(error)
                    )
                    
                    Button("Try Again") {
                        locationManager.requestLocation()
                    }
                    .foregroundStyle(.pink)
                } else if locationManager.location == nil {
                    
                    ProgressView("Getting your location...")
                        .frame(maxWidth: .infinity)
                } else if viewModel.isLoading {
                    ProgressView("Searching for places...")
                        .frame(maxWidth: .infinity)
                } else if let error = viewModel.errorMessage {
                    
                    ContentUnavailableView(
                        "Search Unavailable ",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )
                } else if !viewModel.hasSearched {
                    ContentUnavailableView(
                        "Discover New Places",
                        systemImage: "magnifyingglass",
                        description: Text(
                            "Enter a place or activity to get started."
                        )
                    )
                } else if viewModel.places.isEmpty {
                    
                    ContentUnavailableView(
                        "No Places Found",
                        systemImage: "mappin.slash",
                        description: Text(" Try a difference search or increase your search distance in Preferences.")
                    )
                    
                } else {
                    
                    Text("\(viewModel.places.count) places found")
                        .font(.headline)
                    
                    ForEach(viewModel.places) { place in
                        
                        NavigationLink {
                            
                            PlaceDetailView(place: place)
                            
                        } label: {
                            
                            HStack(spacing: 12) {
                                
                                Image(systemName: place.category.icon)
                                    .font(.title2)
                                    .foregroundStyle(.pink)
                                VStack(alignment: .leading, spacing: 5) {

                                                                    Text(place.name)
                                                                        .font(.headline)

                                                                    Text(place.address)
                                                                        .font(.caption)
                                                                        .foregroundStyle(.secondary)
                                                                }

                                                                Spacer()

                                                                Image(systemName: "chevron.right")
                                                                    .foregroundStyle(.secondary)
                                                            }
                                                            .padding()
                                                            .background(Color(.secondarySystemBackground))
                                                            .clipShape(
                                                                RoundedRectangle(cornerRadius: 12)
                                                            )
                                                        }
                                                        .buttonStyle(.plain)
                                                    }
                                                }
                                            }
                                            .padding()
                                        }
                                        .navigationTitle("Search")
                                        .navigationBarTitleDisplayMode(.inline)
                                        .task {
                                            if ProcessInfo.processInfo.environment[
                                                "XCODE_RUNNING_FOR_PREVIEWS"
                                            ] != "1" {
                                                locationManager.requestLocation()
                                            }
                                        }
                                    }

                                    private func performSearch() {

                                        guard let location = locationManager.location else {
                                            locationManager.requestLocation()
                                            return
                                        }

                                        Task {
                                            await viewModel.searchPlaces(
                                                latitude: location.coordinate.latitude,
                                                longitude: location.coordinate.longitude,
                                                searchDistance: preferences.searchDistance
                                            )
                                        }
                                    }
                                }

                                #Preview {
                                    NavigationStack {
                                        GlobalSearchView()
                                            .environmentObject(SavedPlacesViewModel())
                                    }
                                }
