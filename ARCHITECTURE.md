# MatatuRoute Kampala - Architecture & Design Document

## Overview
A crowd-sourced public transport routing and fare transparency app for Greater Kampala, covering routes like Northern Bypass, Jinja Road, and Entebbe Expressway.

## Core Features

### 1. Live Traffic Density
- Real-time traffic visualization using color-coded overlays
- Crowd-sourced speed data from users
- Historical traffic patterns for peak/off-peak analysis
- Integration with road hazard reports

### 2. Fare Transparency
- Typical taxi/matatu fare ranges in UGX
- Peak vs. off-peak pricing (6-9 AM, 5-8 PM peak hours)
- Route-based fare estimation
- User-contributed fare updates with verification

### 3. Road Hazard Reporting
- Real-time hazard reporting (accidents, construction, floods)
- Photo upload capability
- Community verification system
- Automatic hazard expiration

### 4. Taxi Stage Locator
- GPS-mapped designated taxi stages
- Stage information (routes served, operating hours)
- User reviews and ratings
- Queue length estimates (crowd-sourced)

### 5. Offline Maps
- Mapbox GL with offline tile caching
- OpenStreetMap data for Kampala region
- Pre-downloadable route corridors
- Compressed vector tiles for storage efficiency

## Technical Architecture

### Frontend: Flutter
```
lib/
├── main.dart
├── app.dart
├── config/
│   ├── routes.dart
│   ├── theme.dart
│   └── constants.dart
├── models/
│   ├── route_model.dart
│   ├── fare_model.dart
│   ├── hazard_model.dart
│   ├── stage_model.dart
│   └── traffic_model.dart
├── services/
│   ├── map_service.dart
│   ├── location_service.dart
│   ├── api_service.dart
│   ├── offline_storage.dart
│   └── fare_calculator.dart
├── providers/
│   ├── traffic_provider.dart
│   ├── fare_provider.dart
│   ├── hazard_provider.dart
│   └── map_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── map_screen.dart
│   ├── route_planner_screen.dart
│   ├── fare_checker_screen.dart
│   ├── report_hazard_screen.dart
│   ├── stage_finder_screen.dart
│   └── settings_screen.dart
├── widgets/
│   ├── traffic_overlay.dart
│   ├── fare_card.dart
│   ├── hazard_marker.dart
│   ├── stage_info_card.dart
│   └── offline_indicator.dart
└── utils/
    ├── formatters.dart
    ├── validators.dart
    └── constants.dart
```

### Backend: Node.js/Express or Python/FastAPI
```
/api
├── /traffic
│   ├── GET /density/:route
│   ├── POST /report
│   └── GET /history/:route
├── /fares
│   ├── GET /estimate
│   ├── POST /submit
│   └── GET /ranges/:route
├── /hazards
│   ├── GET /active
│   ├── POST /report
│   ├── PUT /verify/:id
│   └── PUT /resolve/:id
├── /stages
│   ├── GET /nearby
│   ├── GET /:id
│   └── POST /submit
└── /routes
    ├── GET /all
    ├── GET /:id
    └── GET /search
```

### Database: PostgreSQL + PostGIS + Redis
- **PostgreSQL**: Primary data storage with PostGIS for spatial queries
- **Redis**: Real-time traffic cache, session management
- **TimescaleDB**: Time-series traffic data (extension for PostgreSQL)

### Map Services
- **Mapbox GL Native**: Vector tile rendering
- **OpenStreetMap**: Base map data
- **Offline Tile Server**: Self-hosted or pre-bundled tiles

## Data Models

### Route Model
```dart
{
  "id": "string",
  "name": "string", // e.g., "Northern Bypass Route"
  "start_point": {"lat": double, "lng": double},
  "end_point": {"lat": double, "lng": double},
  "path_coordinates": [{"lat": double, "lng": double}],
  "distance_km": double,
  "estimated_duration_min": int,
  "taxi_stages": ["stage_id_1", "stage_id_2"],
  "fare_range": {
    "peak": {"min": int, "max": int},
    "off_peak": {"min": int, "max": int}
  }
}
```

### Fare Model
```dart
{
  "id": "string",
  "route_id": "string",
  "from_stage": "string",
  "to_stage": "string",
  "fare_ugx": int,
  "time_period": "peak" | "off_peak",
  "vehicle_type": "taxi" | "matatu" | "boda",
  "reported_at": "datetime",
  "verified_count": int,
  "user_id": "string"
}
```

### Hazard Model
```dart
{
  "id": "string",
  "type": "accident" | "construction" | "flood" | "breakdown" | "police_checkpoint",
  "location": {"lat": double, "lng": double},
  "severity": "low" | "medium" | "high",
  "description": "string",
  "photo_url": "string?",
  "reported_by": "string",
  "reported_at": "datetime",
  "verified_by": ["user_id_1", "user_id_2"],
  "status": "active" | "resolved" | "expired",
  "expires_at": "datetime"
}
```

### Traffic Density Model
```dart
{
  "route_id": "string",
  "timestamp": "datetime",
  "average_speed_kmh": double,
  "density_level": "low" | "medium" | "high" | "congested",
  "sample_count": int,
  "data_points": [
    {"lat": double, "lng": double, "speed": double, "timestamp": "datetime"}
  ]
}
```

## Key Routes Coverage

### Primary Corridors
1. **Northern Bypass**: Kyanja → Naalya → Seeta
2. **Jinja Road**: City Centre → Nakawa → Ntinda → Jinja
3. **Entebbe Expressway**: City Centre → Airport → Entebbe
4. **Kampala-Entebbe Road**: Alternative route via Kajjansi
5. **Lugard Avenue**: City Centre → Wandegeya → Makerere
6. **Bombo Road**: City Centre → Kawempe → Bombo

### Major Taxi Stages
- Kampala Road Stage
- Old Taxi Park
- New Taxi Park
- Wandegeya Stage
- Nakawa Stage
- Ntinda Stage
- Entebbe Stage

## API Endpoints Detail

### Traffic Endpoints
```
GET /api/v1/traffic/density?route=northern_bypass&time_window=30min
POST /api/v1/traffic/report
  Body: { route_id, lat, lng, speed_kmh }
GET /api/v1/traffic/history?route=jinja_road&date=2024-01-15
```

### Fare Endpoints
```
GET /api/v1/fares/estimate?from=wandegeya&to=ntinda&time=now
POST /api/v1/fares/submit
  Body: { route_id, from_stage, to_stage, fare_ugx, vehicle_type }
GET /api/v1/fares/ranges?route=entebbe_expressway
```

### Hazard Endpoints
```
GET /api/v1/hazards/active?lat=0.3476&lng=32.5825&radius=5km
POST /api/v1/hazards/report
  Body: { type, lat, lng, severity, description, photo? }
PUT /api/v1/hazards/verify/:id
PUT /api/v1/hazards/resolve/:id
```

### Stage Endpoints
```
GET /api/v1/stages/nearby?lat=0.3476&lng=32.5825&radius=2km
GET /api/v1/stages/:id
POST /api/v1/stages/submit
  Body: { name, lat, lng, routes_served[], facilities[] }
```

## Offline Map Strategy

### Implementation Approach
1. **Vector Tiles**: Use Mapbox Vector Tiles (MVT) format
2. **Tile Caching**: SQLite database for offline tile storage
3. **Pre-download Zones**: Allow users to download specific route corridors
4. **Compression**: gzip compression for tiles (60-70% size reduction)
5. **Updates**: Delta updates for changed tiles only

### Storage Structure
```
offline_maps/
├── kampala_central/
│   ├── metadata.json
│   ├── tiles.db (SQLite)
│   └── styles.json
├── northern_bypass_corridor/
├── jinja_road_corridor/
└── entebbe_expressway_corridor/
```

### Download Size Estimates
- Kampala Central (10km²): ~15 MB
- Northern Bypass Corridor: ~25 MB
- Full Greater Kampala: ~80-100 MB

## Security & Privacy

### Authentication
- JWT-based authentication
- Phone number verification (SMS OTP)
- Anonymous reporting allowed with rate limiting

### Data Privacy
- GDPR-compliant data handling
- Location data anonymization after 24 hours
- User consent for data collection
- Opt-out options

### Rate Limiting
- 100 requests/hour for authenticated users
- 20 requests/hour for anonymous users
- Hazard reporting: 5 reports/hour

## Monetization Strategy

### Revenue Streams
1. **Premium Features**: Advanced route planning, ad-free experience
2. **Business API**: Fleet management integration for taxi companies
3. **Sponsored Stages**: Featured listings for taxi stages
4. **Data Licensing**: Aggregated traffic data for urban planning

### Cost Structure
- Mapbox API usage (or self-hosted alternative)
- Server infrastructure (AWS/Azure/GCP)
- SMS verification costs
- Development and maintenance

## Success Metrics

### KPIs
- Daily Active Users (DAU)
- Reports submitted per day
- Fare data accuracy (>90% target)
- Average response time (<200ms API)
- Offline map downloads
- User retention (7-day, 30-day)

### Quality Metrics
- Hazard verification rate
- Fare report consensus score
- Map data freshness
- App crash rate (<1%)

## Deployment Strategy

### Phase 1: MVP (Months 1-3)
- Core map functionality
- Basic fare lookup
- Hazard reporting
- Kampala Central coverage

### Phase 2: Expansion (Months 4-6)
- All major routes
- Offline maps
- Advanced traffic density
- Taxi stage directory

### Phase 3: Enhancement (Months 7-9)
- Predictive traffic
- Route optimization
- Multi-modal transport
- Business partnerships

### Phase 4: Scale (Months 10-12)
- Regional expansion
- Advanced analytics
- API marketplace
- White-label solutions

## Technology Stack Summary

| Component | Technology | Rationale |
|-----------|-----------|-----------|
| Frontend | Flutter | Cross-platform, excellent map support |
| Backend | Node.js + Express | Fast development, real-time capabilities |
| Database | PostgreSQL + PostGIS | Spatial queries, proven reliability |
| Cache | Redis | Real-time traffic data, sessions |
| Maps | Mapbox GL + OSM | Offline support, customization |
| Hosting | AWS/DigitalOcean | Scalability, cost-effectiveness |
| CI/CD | GitHub Actions | Automated testing and deployment |
| Monitoring | Sentry + Prometheus | Error tracking, performance metrics |

## Risk Mitigation

### Technical Risks
- **Map data outdated**: Regular OSM community engagement
- **Low user adoption**: Gamification, referral incentives
- **Data accuracy**: Multi-source verification, ML validation

### Business Risks
- **Competition**: Focus on community-driven features
- **Regulatory changes**: Engage with transport authorities early
- **Revenue challenges**: Diversified monetization strategy

## Future Enhancements

1. **AI-Powered Predictions**: Machine learning for traffic forecasting
2. **Multi-Modal Routing**: Combine taxi, matatu, boda, walking
3. **Payment Integration**: Mobile money fare payment
4. **Fleet Management**: B2B solution for taxi associations
5. **Voice Navigation**: Local language support (Luganda, English)
6. **AR Navigation**: Augmented reality for stage finding
7. **Emergency Services**: Quick access to emergency contacts
8. **Weather Integration**: Rain impact on traffic and fares

---

*Document Version: 1.0*
*Last Updated: 2024*
*Author: MatatuRoute Development Team*
