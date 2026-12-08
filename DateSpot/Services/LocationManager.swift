//
//  LocationManager.swift
//  DateSpot
//
//  Created by Yair Diaz on 12/3/26.
//

import Foundation
import CoreLocation
import Combine

final class LocationManager: NSObject,
                             ObservableObject,
                             CLLocationManagerDelegate {
    
    private let manager = CLLocationManager()
    
    @Published var location: CLLocation?
    
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    
    @Published var errorMessage: String?
    
    override init() {
        super.init()
        
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        
        authorizationStatus = manager.authorizationStatus
    }
    
    //Request permission
    
    func requestLocation() {
        
        errorMessage = nil
        
        switch manager.authorizationStatus {
            
            
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
            
        
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
            
        case .denied, .restricted:
            errorMessage = "Location access is unavailable"
            
        @unknown default:
            break
            
        
            
        }
    }
    
    //Handle permission changes
    
    func locationManagerDidChangeAuthorization(
        _ manager: CLLocationManager
    
    ) {
        
        authorizationStatus = manager.authorizationStatus
        
        switch  authorizationStatus {
       
        case .authorizedWhenInUse, .authorizedAlways:
            errorMessage = nil
            manager.requestLocation()
            
        case .denied, .restricted:
            location = nil
            errorMessage = "Location access is unavailable"
            
        case .notDetermined:
            break
            
        @unknown default:
            break
      
        }
    }
    
    //Recieve the users location
    
    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        
        location = locations.last
        errorMessage = nil
    }
    
    //Handle location errors
    
    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        
        errorMessage = error.localizedDescription
    }


}
