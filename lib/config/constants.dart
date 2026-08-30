/// Kampala route constants
class AppConstants {
  // Mapbox Configuration
  static const String mapboxAccessToken = 'YOUR_MAPBOX_ACCESS_TOKEN';
  static const String mapboxStyleUrl = 'mapbox://styles/mapbox/streets-v11';
  
  // API Configuration
  static const String baseUrl = 'https://api.mataturoute.ug';
  static const String apiVersion = '/api/v1';
  static const int connectionTimeout = 30;
  static const int receiveTimeout = 30;
  
  // Peak Hours (24-hour format)
  static const int morningPeakStart = 6;
  static const int morningPeakEnd = 9;
  static const int eveningPeakStart = 17;
  static const int eveningPeakEnd = 20;
  
  // Cache Durations
  static const Duration trafficCacheDuration = Duration(minutes: 5);
  static const Duration fareCacheDuration = Duration(hours: 1);
  static const Duration hazardCacheDuration = Duration(minutes: 10);
  static const Duration stageCacheDuration = Duration(days: 1);
  
  // Location Settings
  static const double kampalaLatitude = 0.3476;
  static const double kampalaLongitude = 32.5825;
  static const double defaultZoom = 13.0;
  static const double minZoom = 10.0;
  static const double maxZoom = 18.0;
  
  // Hazard Report Settings
  static const int maxHazardPhotoSizeMB = 5;
  static const List<String> allowedPhotoFormats = ['jpg', 'jpeg', 'png'];
  static const int hazardVerificationThreshold = 3;
  static const Duration hazardAutoExpireDuration = Duration(hours: 24);
  
  // Fare Settings
  static const String currencySymbol = 'UGX';
  static const int minFareUGX = 500;
  static const int maxFareUGX = 50000;
  static const int fareVerificationThreshold = 5;
  
  // Route IDs
  static const String routeNorthernBypass = 'northern_bypass';
  static const String routeJinjaRoad = 'jinja_road';
  static const String routeEntebbeExpressway = 'entebbe_expressway';
  static const String routeKampalaEntebbe = 'kampala_entebbe';
  static const String routeLugardAvenue = 'lugard_avenue';
  static const String routeBomboRoad = 'bombo_road';
  
  // Vehicle Types
  static const String vehicleTypeTaxi = 'taxi';
  static const String vehicleTypeMatatu = 'matatu';
  static const String vehicleTypeBoda = 'boda';
  
  // Hazard Types
  static const String hazardAccident = 'accident';
  static const String hazardConstruction = 'construction';
  static const String hazardFlood = 'flood';
  static const String hazardBreakdown = 'breakdown';
  static const String hazardPoliceCheckpoint = 'police_checkpoint';
  
  // Traffic Density Levels
  static const String trafficLow = 'low';
  static const String trafficMedium = 'medium';
  static const String trafficHigh = 'high';
  static const String trafficCongested = 'congested';
  
  // Offline Map Settings
  static const int maxOfflineMapsCount = 5;
  static const int maxOfflineMapSizeMB = 100;
  static const String offlineMapsDirectory = 'offline_maps';
  
  // Notification Settings
  static const String notificationChannelId = 'mataturoute_notifications';
  static const String notificationChannelName = 'MatatuRoute Notifications';
  
  // User Settings
  static const int maxReportsPerHour = 5;
  static const int minAccountAgeForVerificationDays = 7;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
}
