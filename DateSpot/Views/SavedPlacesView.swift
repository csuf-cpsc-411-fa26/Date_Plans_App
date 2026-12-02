//
//  SavedPlacesView.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import SwiftUI

struct SavedPlacesView: View {
    
    @EnvironmentObject private var savedPlacesViewModel: SavedPlacesViewModel
    
    var body: some View {
        
        Group {
            
            //empty state
            
            if savedPlacesViewModel.savedPlaces.isEmpty {
                
                ContentUnavailableView(
                    "No Saved Places",
                    systemImage: "heart.slash",
                    description: Text(
                        "Save your favorite date spots to find them here."
                    )
                    
                )
            } else {
                
                //Display saved places
                
                List {
                    
                    ForEach(savedPlacesViewModel.savedPlaces) {
                        place in
                        
                        NavigationLink {
                            
                            PlaceDetailView(place: place)
                        } label: {
                            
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
                                        .foregroundStyle(.pink)
                                    
                                    Text(place.address)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                
                                Spacer()
                            }
                            
                            .padding(.vertical, 8)
                        }
                        
                        //Remove a saved place
                        
                        .swipeActions(edge: .trailing) {
                            
                            Button(role: .destructive) {
                                
                                withAnimation { savedPlacesViewModel.removePlace(place)
                                }
                            } label: {
                                
                                Label(
                                    "Remove",
                                    systemImage: "trash"
                                )
                            }
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Saved Places")
    }
}

#Preview {
    NavigationStack {
        SavedPlacesView()
    }
    .environmentObject(SavedPlacesViewModel())
}
