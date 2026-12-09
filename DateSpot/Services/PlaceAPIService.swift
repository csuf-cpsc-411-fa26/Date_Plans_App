//
//  PlaceAPIService.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import Foundation
import MapKit
import CoreLocation

@MainActor
final class PlaceAPIService {
    
    func fetchPlaces(
        latitude: Double,
        longitude: Double,
        category: PlaceCategory,
        searchDistance: Double = 5.0
    ) async throws -> [Place] {
    
        
        let searchQueries: [String]
        
        //Determine what type of place to search for
        switch category {
            
        case .restaurant:
            searchQueries = ["Restaurants"]
            
        case .cafe:
            searchQueries = ["Coffee shops"]
            
        case .outdoors:
            searchQueries = [
                "Parks",
                "Hiking trails",
                "Botanical gardens",
                "Beaches"
            ]
            
        case .entertainment:
            searchQueries = [
                
                "Movie theaters",
                "Museums",
                "Comedy clubs",
                "Performing arts theaters"
            ]
            
        case .activities:
            searchQueries = [
                "Bowling alleys",
                "Mini golf",
                "Arcades",
                "Escape rooms"
                
            ]
        
        case .general:
            searchQueries = []
            
        }
        
        // Set the search location
        
        let coordinate = CLLocationCoordinate2D(
            latitude: latitude,
            longitude: longitude
            
        )
        
        let userLocation = CLLocation(
            latitude: latitude,
            longitude: longitude
            
        )
        
        // Define the search region
        
        let distanceInMeters = searchDistance * 1609.344
        
        let region = MKCoordinateRegion(
            center: coordinate,
            latitudinalMeters: distanceInMeters * 2,
            longitudinalMeters: distanceInMeters * 2
        )
        
        var allPlaces: [Place] = []
        var seenIDs: Set<String> = []
        
        var lastError: Error?
        var successfulSearches = 0
        
        // Perform each search
        
        for searchQuery in searchQueries {
            try Task.checkCancellation()
            
            let request = MKLocalSearch.Request()
            
            request.naturalLanguageQuery = searchQuery
            request.region = region
            request.resultTypes = .pointOfInterest
            
            let search = MKLocalSearch(request: request)
            
            do {
                
                let response = try await search.start()
                
                successfulSearches += 1
                
                for item in response.mapItems {
                    
                    guard let name = item.name else {
                        continue
                    }
                    
                    let coordinate = item.location.coordinate
                    
                    let placeLocation = CLLocation(
                        latitude: coordinate.latitude,
                        longitude: coordinate.longitude
                    )
                    
                    let distance = userLocation.distance(
                        from: placeLocation
                    )
                    
                    // Exclude places outside the preferred distance
                    
                    guard distance <= distanceInMeters else {
                        continue
                    }
                    
                    let address = item.address?.fullAddress
                    ?? "Address not available"
                    
                    let id = item.identifier?.rawValue
                    ?? "\(name)-\(coordinate.latitude)-\(coordinate.longitude)"
                    
                    // Prevent duplicates
                    
                    guard seenIDs.insert(id).inserted else {
                        continue
                    }
                    
                    let place = Place(
                        id: id,
                        name: name,
                        category: category,
                        address: address,
                        latitude: coordinate.latitude,
                        longitude: coordinate.longitude,
                        rating: nil,
                        priceLevel: nil,
                        description: category.rawValue,
                        isRated: false
                    )
                    
                    allPlaces.append(place)
                    
                }
                
            } catch {
                
                try Task.checkCancellation()
                
                lastError = error
                
                print("Seach failed for \(searchQuery): \(error)")
            }
            
        }
        
        
        if successfulSearches == 0, let lastError = lastError {
            
            throw lastError
            
        }
        
        return allPlaces
        
    }
    
    func searchPlaces(
        query: String,
        latitude: Double,
        longitude: Double,
        searchDistance: Double = 5.0
    ) async throws -> [Place] {
        
        
        guard !query.trimmingCharacters(
            in: .whitespacesAndNewlines
        ) .isEmpty else {
            return []
        }
        
        let coordinate = CLLocationCoordinate2D(
            latitude: latitude,
            longitude: longitude
        )
        
        let userLocation = CLLocation(
            latitude: latitude,
            longitude: longitude
            
        )
        
        //Define the search region
        
        let distanceInMeters = searchDistance * 1609.344
        
        let region = MKCoordinateRegion(
            center: coordinate,
            latitudinalMeters: distanceInMeters * 2,
            longitudinalMeters: distanceInMeters * 2
            
        )
        
        let request = MKLocalSearch.Request()
        
        request.naturalLanguageQuery = query
        request.region = region
        request.resultTypes = .pointOfInterest
        
        //Perform the search
        
        let search = MKLocalSearch(request: request)
        
        let response = try await search.start()
        
        var seenIDs: Set<String> = []
        
        //convert results into place objects
        
        return response.mapItems.compactMap { item -> Place? in
        
            guard let name = item.name else {
                return nil
            }
        
            let coordinate = item.location.coordinate
            
            let placeLocation = CLLocation(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude
                
            )
            
            let distance = userLocation.distance(
                from: placeLocation
            )
            
            guard distance <= distanceInMeters else {
                return nil
            }
            
            let address = item.address?.fullAddress
                ?? "Address not available"
            
            let id = item.identifier?.rawValue
                ?? "\(name)-\(coordinate.latitude)-\(coordinate.longitude)"
            
            guard seenIDs.insert(id).inserted else {
                return nil
            }
            
            return Place(
                id: id,
                name: name,
                category: .general,
                address: address,
                latitude: coordinate.latitude,
                longitude: coordinate.longitude,
                rating: nil,
                priceLevel: nil,
                description: "Search Result",
                isRated: false
            )
            
        }
    }
}
