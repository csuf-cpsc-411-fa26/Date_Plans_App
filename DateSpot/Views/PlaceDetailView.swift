//
//  PlaceDetailView.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import SwiftUI
import MapKit
import CoreLocation

struct PlaceDetailView: View {
    
    let place: Place
    
    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                //Category banner
                
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.pink.opacity(0.15))
                        .frame(height: 200)
                    
                    Image(systemName: place.category.icon)
                        .font(.system(size: 75))
                        .foregroundStyle(.pink)
                }
                
                //Place name and category
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text(place.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(place.category.rawValue)
                        .font(.headline)
                        .foregroundStyle(.pink)
                }
                
                //Place name and category
                VStack(alignment: .leading, spacing: 8) {
                    
                    Text(place.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(place.category.rawValue)
                        .font(.headline)
                        .foregroundStyle(.pink)
                }
                
                Divider()
                
                // About the place
                
                VStack(alignment: .leading, spacing: 10) {
                    
                    Text("About")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Location")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Label(
                        place.address,
                        systemImage: "mappin.and.ellipse"
                    )
                    
                    .foregroundStyle(.secondary)
                
                }
                //Map
                Map(initialPosition: .region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(
                            latitude: place.latitude, longitude: place.longitude
                        ),
                        span: MKCoordinateSpan(
                            latitudeDelta: 0.01, longitudeDelta: 0.01
                )
            )
                )) {
                    Marker(
                        place.name,
                        coordinate: CLLocationCoordinate2D(
                            latitude: place.latitude, longitude: place.longitude
                            )
                    )
                    .tint(.pink)
                }
                .frame(height: 220)
                .clipShape(
                    RoundedRectangle(cornerRadius: 16)
                )
                
                //Directions button
                
                Button {
                    openDirections()
                } label: {
                    Label(
                        "Get Directions",
                        systemImage:  "location.fill"
                    )
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .backgroundStyle(Color.pink)
                    .foregroundStyle(.white)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 14)
                        
                    )
                }
            }
            .padding()
        }
        .navigationTitle("Place Detials")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func openDirections() {
        
        let location = CLLocation(latitude: place.latitude, longitude: place.longitude
        )
        
       let mapItem = MKMapItem(
        location: location,
        address: nil
        )
        
        mapItem.name = place.name
        
        mapItem.openInMaps(
            launchOptions: [
                MKLaunchOptionsDirectionsModeKey:
                    MKLaunchOptionsDirectionsModeDriving
            ]
        )
        
    }
}
