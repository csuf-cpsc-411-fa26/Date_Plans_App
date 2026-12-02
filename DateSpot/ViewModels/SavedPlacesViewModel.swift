//
//  SavedPlacesViewModel.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/1/26.
//

import Foundation
import Combine

final class SavedPlacesViewModel: ObservableObject {
    
    @Published private(set) var savedPlaces: [Place] = []
    
    private let storageKey = "savedPlaces"
    
    init() {
        loadPlaces()
        
    }
    
    //Check if a place is already saved
    
    func isSaved(_ place: Place) -> Bool {
        savedPlaces.contains { $0.id == place.id}
        
    }
    
    //Save a place
    func savePlace( _ place: Place) {
        
        guard !isSaved(place) else {
            return
        }
        
        savedPlaces.append(place)
        storePlaces()
    }
    
    //Remove a saved place
    
    func removePlace(_ place: Place) {
        
        savedPlaces.removeAll {
        $0.id == place.id
    }
    
    storePlaces()
}

//Toggle between saved and unsaved

func toggleSaved(_ place: Place) {
    
    if isSaved(place) {
        removePlace(place)
    } else {
        savePlace(place)
    }
}

// Store saved places permanently

private func storePlaces() {
    
    
    if let encoded = try? JSONEncoder().encode(savedPlaces) {
        
        UserDefaults.standard.set(encoded, forKey: storageKey)
    }
}

private func loadPlaces() {
    guard let data = UserDefaults.standard.data(forKey: storageKey
    
    ) else {
        return
    }
    
    if let decoded = try? JSONDecoder().decode([Place].self,from:data
    ){
        savedPlaces = decoded
        }
    }
}
