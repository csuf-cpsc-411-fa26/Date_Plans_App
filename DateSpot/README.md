# DateSpot

##Project Information 

- Course: CPSC 411 - Mobile Device Application Programming for iOS
- University: California State University, Fullerton
- Semester: Fall 2026
- Instructor: Dr. Duy Ho
- Developer(s): Yair Diaz 

## Project Description

DateSpot is an iOS mobile application developed using Swift and SwiftUI that helps users discover nearby locations and activities for solo or couple dates

It also integrates real-time weather information to help users decide whether indoor or outdoor activities may be more suitable. 

## Major features


### 1. Home Screen

- Select between Solo and Couple mode.
- Browse five different exploration categories.
- View current weather conditions
- Access Global Search, Saved Places, and Preferences.

### 2. Category Exploration

Users can discover nearby locations through five categories:

- Restaurants
- Cafes
- Activities 
- Outdoor Spots
- Entertainment

Locations are retrieved dynamically using Apple MapKit and filtered according to the user's search distance.

### 3. Global Search

- Search for specific businesses, attractions, or activities.
- Retrieve real-world locations using Apple MapKit.
- Filter results based on the user's search distance.

### 4. Place Details

- Display the name and address of a selected location.
- Display the location on a map.
- Open Apple Maps for directions.
- Add or remove locations from favorites.

### 5. Saved Places 

- Save favorite locations.
- View previously saved locations.
- Remove locations from the saved list.
- Retain saved locations after closing and reopening the application.

### 6. User Preferences 

Users can customize: 

- Preferred date mode.
- Maximum search distance from 1 to 25 miles.
- Preferred exploration categories.

Preferences are saved locally and restored when the application is relaunched. 

### 7. Weather Integrations 

The application displays current weather information based on the user's locations, 
including:

- Temperature in Fahrenheit.
- Current weather conditions
- Wind Speed
- Precipitation
- Indoor or outdoor activity recommendation.

## Application Screens

The application contains six primary functional SwiftUI views:

| View | Purpose |
| --- | --- |
| HomeView | Main navigation, date mode, categories, and weather |
| ExploreView | Discover nearby places by category |
| GlobalSearchView | Search for specific places and activities |
| PlaceDetailView | Display location details, maps, and directions |
| SavedPlacesView | Manage favorite locations |
| PreferencesView | Customize application preferences |

Navigation is implemented using NavigationStack and NavigationLink.

## Technologies Used

- Swift
- SwiftUI
- Xcode
- Apple MapKit
- Core Location
- Open-Meteo Weather API
- URLSession
- JSONEncoder
- JSONDecoder
- UserDefaults
- AppStorage
- Git and Github

## Application Architecture

DateSpot uses a Model-View-ViewModel (MVVM) approach to seperate applicaiton data,
user interface components, and application logic. 

### Models 

Models define the applications data structures, including: 

- Place
- PlaceCategory
- DateMode
- UserPreferences
- Weather

### Views 

SwiftUI views display application information and handle user interactions.

### ViewModels

ViewModels manage application state, search results, saved places, and weather information.

### Services 

Service handle location requests, MapKit searches, and communication with the external weather API.

## Swift Data Strcutures and Types
he application uses the following Swift data structures and types:

| Data Type | Implementation |
| --- | --- |
| Array | Stores collections of places and saved locations |
| Set | Stores preferred categories and prevents duplicate search results |
| Struct | Represents places, weather information, and user preferences |
| Class | Implements ViewModels and API services |
| Enum | Represents date modes and place categories |
| Optional | Handles unavailable location, weather, and place information |

These types are used throughout the application to manage data, application state, and user interactions.

## External API Integration

### Apple MapKit

Apple MapKit is used to retrieve real-world locations based on the user's current geographical location.

The application uses MKLocalSearch to retrieve information such as:

- Place names.
- Addresses.
- Latitude and longitude.
- Nearby businesses and attractions.

Core Location provides the user's current location. Search results are filtered according to the maximum distance selected in Preferences.

MapKit is also used to display maps and provide access to directions through Apple Maps.

No separate API key is required for the native MapKit functionality used in this application.

Documentation:
https://developer.apple.com/documentation/mapkit

### Open-Meteo Weather API

Open-Meteo is an external weather API used to retrieve current weather conditions based on the user's latitude and longitude.

API endpoint:

https://api.open-meteo.com/v1/forecast

The application uses URLSession to make HTTP requests and JSONDecoder to decode the returned JSON data into Swift models.

The retrieved weather information includes:

- Temperature.
- Weather condition code.
- Wind speed.
- Precipitation.

The application implements loading, success, and error states when retrieving weather information.

The public non-commercial Open-Meteo endpoint used in this project does not require an API key. Usage is subject to Open-Meteo's terms and request limits.

Documentation:
https://open-meteo.com/en/docs

## Persistent User Data

DateSpot stores user-specific information locally using UserDefaults and AppStorage.

### Saved Places

When a user saves a location:

1. The selected place is added to the saved places collection.
2. JSONEncoder converts the collection into encoded data.
3. The encoded data is stored using UserDefaults.
4. When the application is reopened, JSONDecoder restores the saved places.
5. Users can remove saved locations, and the updated collection is stored again.

### User Preferences

User preferences are stored using AppStorage and encoded using JSONEncoder.

Stored preferences include:

- Preferred date mode.
- Maximum search distance.
- Preferred exploration categories.

When the application is relaunched, the saved preferences are decoded and restored.

All persistent data is stored locally on the user's device. An external database or user account is not required.

## Animation and Appearance

The application includes meaningful animations to provide visual feedback when users add or remove favorite locations and select preferred categories.

DateSpot supports both Light Mode and Dark Mode using system-adaptive SwiftUI colors and interface components.

## Installation and Setup

### Requirements

- Mac computer with macOS.
- Xcode with a compatible iOS SDK.
- iOS Simulator or physical iPhone.
- Internet connection.
- Location Services enabled.

### Setup Instructions

1. Clone or download this GitHub repository.
2. Open the DateSpot Xcode project.
3. Select an iOS Simulator or connected iPhone.
4. If using a physical iPhone, configure Signing & Capabilities with your Apple development team.
5. Press Command + B to build the project.
6. Press Command + R to run the application.
7. Allow location access when prompted.
8. Begin exploring nearby locations.

When using an iOS Simulator, configure a simulated location if location services do not provide a location automatically.

No additional third-party packages or API keys are required for the current implementation.

## Application Screenshots

### Home Screen

<img width="1206" height="2622" alt="Home Screen" src="https://github.com/user-attachments/assets/2de1d5cf-0380-4038-8586-d671defbfc85" />


### Category Exploration 

<img width="1206" height="2622" alt="Explore_Categories" src="https://github.com/user-attachments/assets/1c42b9b3-f9f4-4f5a-ac1d-886abc73ca5b" />

### Global Search 

<img width="448" height="130" alt="globalsearch" src="https://github.com/user-attachments/assets/60c0d68a-9c05-4a3a-92bf-170e72c92efd" />


### Place Details

<img width="1206" height="2622" alt="placedetails" src="https://github.com/user-attachments/assets/bada64ac-4bc0-449e-9f0c-df3651dfbdb6" />


### Saved Places

<img width="1206" height="2622" alt="savedplaces" src="https://github.com/user-attachments/assets/f3be996d-c7ff-4765-a036-067e6f09e4c3" />


### User Preferences

<img width="1206" height="2622" alt="userpreferences" src="https://github.com/user-attachments/assets/e7af8f01-f2a5-4bca-baab-25b631494d93" />


### Weather integration

<img width="447" height="297" alt="weatherintegration" src="https://github.com/user-attachments/assets/6260b7ce-674d-4a62-b491-063d6385543b" />


## Application Testing

Tested the application on a physical iPhone.

| Test | Result |
| --- | --- |
| Application launches without crashing | Passed |
| All five exploration categories work | Passed |
| Global Search returns real places | Passed |
| Place details and directions work | Passed |
| Saving and removing favorite places works | Passed |
| Saved places persist after relaunch | Passed |
| Preferences persist after relaunch | Passed |
| Maximum search distance affects results | Passed |
| Weather information displays correctly | Passed |
| Favorite button animation works | Passed |

All 10 final manual application tests passed.

## Known Limitations

- An internet connection is required to retrieve live location and weather information.
- Location access is required for nearby place discovery.
- MapKit may return a limited number of locations depending on the search query and geographical area.
- Search distance is calculated using straight-line geographical distance rather than driving distance.
- Business ratings and pricing information are not currently available through the implemented MapKit search.
- Weather recommendations are based on current conditions rather than future forecasts.
- Saved locations and preferences are stored locally and are not synchronized across multiple devices.

## Conclusion

DateSpot demonstrates the implementation of a functional iOS application using Swift and SwiftUI.

The application integrates navigation, external API communication, meaningful data structures, location services, user interaction, persistent storage, and animation to provide a practical location discovery experience.

This project was developed as the final semester project for CPSC 411 at California State University, Fullerton.

