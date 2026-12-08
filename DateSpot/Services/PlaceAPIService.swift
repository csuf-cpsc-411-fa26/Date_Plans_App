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
        
        let searchQuery: String
        
        //Determine what type of place to search for
        switch category {
            
        case .restaurant:
            searchQuery = "Restaurants"
            
        case .cafe:
            searchQuery = "Coffee shops"
            
        case .outdoors:
            searchQuery = "Parks"
            
        case .entertainment:
            searchQuery = "Entertainment"
            
        case .activities:
            searchQuery = "Recreational activities"
            
        }
        
        // Set the search location
        
        let coordinate = CLLocationCoordinate2D(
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
        
        //Configure the search request
        
        let request = MKLocalSearch.Request()
        
        request.naturalLanguageQuery = searchQuery
        request.region = region
        request.resultTypes = .pointOfInterest
        
        // Perform the search
        
        let search = MKLocalSearch(request: request)
        
        let response = try await search.start()
        
        //Convert MapKit results into Place Objects
        return response.mapItems.compactMap { item -> Place? in
        
            guard let name = item.name else {
                return nil
            }
            
            let coordinate = item.location.coordinate
            
            //Calculate distance from the user
            
            let userLocation = CLLocation(
                latitude: latitude,
                longitude: longitude
                
            )
            
            let placeLocation = CLLocation(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude
            )
            
            let distance = userLocation.distance(from: placeLocation)
            
            //Exlcude places outside the preferred distance
            guard distance <= distanceInMeters else {
                return nil
            }
            
            
            let address = item.address?.fullAddress
                ?? "Address not available"
            
            let id = item.identifier?.rawValue
            ?? "\(name)-\(coordinate.latitude)-\(coordinate.longitude)"
            
            return Place(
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
            
            }
    }
}
