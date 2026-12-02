//
//  ContentView.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var savedPlacesViewModel =
        SavedPlacesViewModel()
    
    var body: some View {
        
        Homeview()
            .environmentObject(savedPlacesViewModel)
    }
}

#Preview {
    ContentView()
}
