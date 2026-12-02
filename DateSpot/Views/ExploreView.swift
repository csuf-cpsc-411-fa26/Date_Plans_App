//
//  ExploreView.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import SwiftUI

struct ExploreView: View {
    
    let category: PlaceCategory
    let mode: DateMode
    
    @StateObject private var viewModel = PlaceSearchViewModel()
    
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
                
                if viewModel.isLoading {
                    
                    ProgressView("Finding places...")
                        .frame(maxWidth: .infinity)
                        .padding(40)
                    
                    //Error state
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
                await loadPlaces()
            }
        }
        
        private func loadPlaces() async {
            
            await viewModel.searchPlaces(
                latitude: 33.8704,
                longitude: -117.9242,
                category: category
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


