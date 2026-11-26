//
//  PlaceAPIService.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import Foundation

final class PlaceAPIService {
    
    private let baseURL =
    "https://overpass-api.de/api/interperter"
    
    func fetchPlaces (
        latitude: Double,
        longitude: Double,
        category: PlaceCategory
    ) async throws -> [Place] {
        
        let filter: String
        
        switch category {
        case .restaurant:
            filter = #"["amenity"="restaurant"]"#
            
        case .cafe:
            filter = #"["amenity"="cafe"]"#
            
        case .activities:
            filter = #"["leisure"~"sports_centre|fitness_center|bowling_alley"]"#
            
        case .entertainment:
            filter = #"["amenity"~"cinema|theatre|arts_centre]"#
        case .outdoors:
            filter = #"["leisure"~"park|garden|nature_reserve"]"#
        }
        
        let query = """
            [out:json][timeout:25];
        (
            nwr(around:3000,\(latitude),\(longitude))\(filter)];
        );
        out center;
        """
        
        guard let url = URL(
            string:baseURL
        ) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url:url)
        request.httpMethod = "POST"
        request.timeoutInterval = 45
        request.setValue("application/x-www-form-urlencoder", forHTTPHeaderField: "Content-Type"
        )
        
        var components = URLComponents()
        components.queryItems = [
            URLQueryItem(name: "data", value: query)
        ]
        
        request.httpBody = components
            .percentEncodedQuery?
            .data(using: .utf8)
        
        let (data,response) = try await URLSession.shared.data(for: request
        )
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        let decodedResposne = try JSONDecoder().decode(OverpassResponse.self, from: data
        )
        
        return decodedResposne.elements.compactMap {
            element in
            
            guard let name = element.tags?["name"] else {
                return nil
            }
            
            guard let latitude = element.lat ?? element.center?.lat,
                  let longitude = element.lon ?? element.center?.lon else {
                return nil
            }
            
            let tags = element.tags ?? [:]
            
            let streetAddress = [
                tags["addr:housenumber"],
                tags["addr:street"]
            ]
                .compactMap { $0 }
                .joined(separator: " ")
            
            let address = [
                streetAddress,
                tags["addr:city"] ?? ""
            ]
                .filter { !$0.isEmpty }
                .joined(separator: ", ")
            
            let description = tags["cuisine"]
                ?? tags["decription"]
            ?? category.rawValue
            
            return Place(
                id: "\(element.type)-\(element.id)",
                name: name,
                category: category,
                address: address.isEmpty
                    ? "Address not available"
                    : address,
                latitude: latitude,
                longitude: longitude,
                rating: nil,
                priceLevel: nil,
                description: description,
                isRated: false
            )
        }
    }
}

private struct OverpassResponse: Decodable {
    let elements: [OverpassElement]
}

private struct OverpassElement: Decodable {
    let type: String
    let id: Int
    let lat: Double?
    let lon: Double?
    let center: OverpassCoordinate?
    let tags: [String: String]?
}

private struct OverpassCoordinate: Decodable {
    let lat: Double
    let lon: Double
}
