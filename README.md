# MatatuRoute Kampala

A crowd-sourced public transport routing and fare transparency app for Greater Kampala, covering routes like Northern Bypass, Jinja Road, Entebbe Expressway, and more.

## Features

### 🚦 Live Traffic Density
- Real-time traffic visualization with color-coded overlays
- Crowd-sourced speed data from users
- Historical traffic patterns for peak/off-peak analysis
- Integration with road hazard reports

### 💰 Fare Transparency
- Typical taxi/matatu fare ranges in UGX
- Peak vs. off-peak pricing (6-9 AM, 5-8 PM)
- Route-based fare estimation
- User-contributed fare updates with verification

### ⚠️ Road Hazard Reporting
- Real-time hazard reporting (accidents, construction, floods)
- Photo upload capability
- Community verification system
- Automatic hazard expiration

### 🚏 Taxi Stage Locator
- GPS-mapped designated taxi stages
- Stage information (routes served, operating hours)
- User reviews and ratings
- Queue length estimates (crowd-sourced)

### 📱 Offline Maps
- Mapbox GL with offline tile caching
- OpenStreetMap data for Kampala region
- Pre-downloadable route corridors
- Compressed vector tiles for storage efficiency

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # App configuration
├── config/
│   ├── routes.dart          # Navigation routes
│   ├── theme.dart           # App theming
│   └── constants.dart       # App constants
├── models/
│   ├── route_model.dart     # Route data model
│   ├── fare_model.dart      # Fare data model
│   ├── hazard_model.dart    # Hazard data model
│   ├── stage_model.dart     # Taxi stage model
│   └── traffic_model.dart   # Traffic data model
├── services/
│   ├── api_service.dart     # API client
│   ├── map_service.dart     # Map integration
│   └── location_service.dart # Location services
├── providers/
│   ├── traffic_provider.dart # Traffic state management
│   ├── fare_provider.dart    # Fare state management
│   ├── hazard_provider.dart  # Hazard state management
│   └── map_provider.dart     # Map state management
├── screens/
│   ├── home_screen.dart      # Home dashboard
│   ├── map_screen.dart       # Interactive map
│   ├── route_planner.dart    # Route planning
│   ├── fare_checker.dart     # Fare lookup
│   ├── report_hazard.dart    # Hazard reporting
│   ├── stage_finder.dart     # Stage locator
│   └── settings.dart         # App settings
├── widgets/
│   ├── traffic_overlay.dart  # Traffic layer widget
│   ├── fare_card.dart        # Fare display card
│   └── hazard_marker.dart    # Hazard marker
└── utils/
    └── formatters.dart       # Utility functions
```

## Getting Started

### Prerequisites
- Flutter SDK >= 3.0.0
- Dart >= 3.0.0
- Android Studio / VS Code
- Mapbox Access Token (for maps)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd matatu-route-kampala
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Mapbox:
   - Get your access token from [Mapbox](https://www.mapbox.com/)
   - Update `lib/config/constants.dart` with your token

4. Run the app:
```bash
flutter run
```

## Key Routes Covered

- **Northern Bypass**: Kyanja → Naalya → Seeta
- **Jinja Road**: City Centre → Nakawa → Ntinda → Jinja
- **Entebbe Expressway**: City Centre → Airport → Entebbe
- **Kampala-Entebbe Road**: Via Kajjansi
- **Lugard Avenue**: City Centre → Wandegeya → Makerere
- **Bombo Road**: City Centre → Kawempe → Bombo

## Major Taxi Stages

- Kampala Road Stage
- Old Taxi Park
- New Taxi Park
- Wandegeya Stage
- Nakawa Stage
- Ntinda Stage
- Entebbe Stage

## Technology Stack

| Component | Technology |
|-----------|-----------|
| Frontend | Flutter |
| State Management | Provider |
| Maps | Mapbox GL + OSM |
| HTTP Client | http package |
| Local Storage | SharedPreferences, SQLite |
| Location | Geolocator |

## API Endpoints

See [ARCHITECTURE.md](./ARCHITECTURE.md) for complete API documentation.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License.

---

*Built for Greater Kampala's public transport community*
