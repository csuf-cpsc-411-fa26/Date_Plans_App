//
//  PreferencesView.swift
//  DateSpot
//
//  Created by Yair Diaz on 10/22/26.
//

import SwiftUI

struct PreferencesView: View {
    
    @State private var preferences = UserPreferences()
    
    @AppStorage("userPreferences")
    private var storedPrefences: Data = Data()
    
    var body: some View {
        
        Form {
            
            
            // Date Mode
            
            Section("Perferred Date Mode") {
                Picker("Date Mode", selection: $preferences.preferredMode) {
                    ForEach(DateMode.allCases) {
                        mode in
                        
                        Text(mode.rawValue)
                            .tag(mode)
                    }
                }
                
                .pickerStyle(.segmented)
            }
            
            //Budget
            Section("Budget") {
                Picker("Budget Level", selection: $preferences.budget) {
                    ForEach(BudgetLevel.allCases) { budget in
                        Text("\(budget.symbol) - \(budget.rawValue)")
                            .tag(budget)
                    }
                }
            }
                
                //Search Distance
                
                Section("Search Distance") {
                    
                    Text("Maximum Distancce: \(Int(preferences.searchDistance)) miles")
                    Slider(value: $preferences.searchDistance,
                           in: 1...25,
                           step: 1
                    )
                    .tint(.pink)
                    
                    HStack {
                        
                        Text("1 miles")
                        
                        Spacer()
                        
                        Text("25 miles")
                        
                        
                    }
                    
                    .font(.caption)
                    .foregroundStyle(.secondary)
                }
                
                //Preferred Categories
                Section("Preferred Categories") {
                    
                    ForEach(PlaceCategory.allCases) {
                        category in
                        Button {
                            
                            toggleCategory(category)
                            
                        } label: {
                            
                            HStack {
                                
                                Image(systemName: category.icon)
                                    .foregroundStyle(.pink)
                                
                                Text(category.rawValue)
                                    .foregroundStyle(Color.primary)
                                
                                Spacer()
                                
                                Image(
                                    systemName:
                                        preferences.preferredCategories.contains(category)
                                    ? "checkmark.circle.fill"
                                    : "circle"
                                )
                                .foregroundStyle(.pink)
                                
                            }
                        }
                        
                        .buttonStyle(.plain)
                    }
                }
                
                // Reset Prefernces
                Section {
                    
                    Button("Reset Preferences", role: .destructive) {
                        preferences = UserPreferences()
                        savePreferences()
                    }
                }
            }
            .navigationTitle("Preferences")
            .onAppear {
                loadPreferences()
            }
            .onChange(of: preferences.preferredMode) {
                savePreferences()
            }
            .onChange(of: preferences.budget) {
                savePreferences()
            }
            .onChange(of: preferences.searchDistance) {
                savePreferences()
            }
            .onChange(of: preferences.preferredCategories) {
                savePreferences()
            }
        }
        
        //Select or deselct a category
        
        private func toggleCategory(_ category: PlaceCategory) {
            
            withAnimation(.easeInOut(duration: 0.2)) {
                
                if preferences.preferredCategories.contains(category) {
                    
                    preferences.preferredCategories.remove(category)
                    
                } else {
                    
                    preferences.preferredCategories.insert(category)
                }
            }
        }
        
        private func savePreferences() {
            
            if let encoded = try? JSONEncoder().encode(preferences) {
                storedPrefences = encoded
            }
        }
        
        private func loadPreferences() {
            
            if let decoded = try? JSONDecoder().decode(
                UserPreferences.self,
                from: storedPrefences
            ) {
                
                preferences = decoded
            }
            
        }
        
    }
    
    #Preview {
        NavigationStack {
                PreferencesView()
            }
        }
