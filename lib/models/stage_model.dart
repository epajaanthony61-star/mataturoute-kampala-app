import 'package:equatable/equatable.dart';

class StageModel extends Equatable {
  final String id;
  final String name;
  final GeoPoint location;
  final List<String> routesServed;
  final List<String> facilities;
  final String? operatingHours;
  final double? rating;
  final int reviewCount;
  final int? queueLengthEstimate;
  final DateTime lastUpdated;

  const StageModel({
    required this.id,
    required this.name,
    required this.location,
    required this.routesServed,
    required this.facilities,
    this.operatingHours,
    this.rating,
    required this.reviewCount,
    this.queueLengthEstimate,
    required this.lastUpdated,
  });

  factory StageModel.fromJson(Map<String, dynamic> json) {
    return StageModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      location: GeoPoint.fromJson(json['location']),
      routesServed: List<String>.from(json['routes_served'] ?? []),
      facilities: List<String>.from(json['facilities'] ?? []),
      operatingHours: json['operating_hours'],
      rating: json['rating']?.toDouble(),
      reviewCount: json['review_count'] ?? 0,
      queueLengthEstimate: json['queue_length_estimate'],
      lastUpdated: DateTime.parse(json['last_updated'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location.toJson(),
      'routes_served': routesServed,
      'facilities': facilities,
      'operating_hours': operatingHours,
      'rating': rating,
      'review_count': reviewCount,
      'queue_length_estimate': queueLengthEstimate,
      'last_updated': lastUpdated.toIso8601String(),
    };
  }

  bool get hasRating => rating != null && rating! > 0;

  String get queueStatus {
    if (queueLengthEstimate == null) return 'Unknown';
    if (queueLengthEstimate! < 10) return 'Short';
    if (queueLengthEstimate! < 30) return 'Medium';
    return 'Long';
  }

  @override
  List<Object?> get props => [
        id,
        name,
        location,
        routesServed,
        facilities,
        operatingHours,
        rating,
        reviewCount,
        queueLengthEstimate,
        lastUpdated,
      ];
}

class GeoPoint extends Equatable {
  final double latitude;
  final double longitude;

  const GeoPoint({required this.latitude, required this.longitude});

  factory GeoPoint.fromJson(Map<String, dynamic> json) {
    return GeoPoint(
      latitude: (json['lat'] ?? 0).toDouble(),
      longitude: (json['lng'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': latitude,
      'lng': longitude,
    };
  }

  @override
  List<Object?> get props => [latitude, longitude];
}

// Predefined major taxi stages in Kampala
class KnownStages {
  static const List<Map<String, dynamic>> kampalaStages = [
    {
      'id': 'kampala_road',
      'name': 'Kampala Road Stage',
      'lat': 0.3136,
      'lng': 32.5811,
      'routes': ['Jinja Road', 'Entebbe Road', 'Bombo Road'],
    },
    {
      'id': 'old_taxi_park',
      'name': 'Old Taxi Park',
      'lat': 0.3108,
      'lng': 32.5753,
      'routes': ['All Routes'],
    },
    {
      'id': 'new_taxi_park',
      'name': 'New Taxi Park',
      'lat': 0.3089,
      'lng': 32.5731,
      'routes': ['Upcountry Routes'],
    },
    {
      'id': 'wandegeya',
      'name': 'Wandegeya Stage',
      'lat': 0.3354,
      'lng': 32.5692,
      'routes': ['Bombo Road', 'Makerere', 'Mulago'],
    },
    {
      'id': 'nakawa',
      'name': 'Nakawa Stage',
      'lat': 0.3342,
      'lng': 32.6156,
      'routes': ['Jinja Road', 'Industrial Area'],
    },
    {
      'id': 'ntinda',
      'name': 'Ntinda Stage',
      'lat': 0.3514,
      'lng': 32.6189,
      'routes': ['Jinja Road', 'Northern Bypass'],
    },
    {
      'id': 'entebbe',
      'name': 'Entebbe Stage',
      'lat': 0.0564,
      'lng': 32.4634,
      'routes': ['Entebbe Road', 'Airport'],
    },
    {
      'id': 'kyanja',
      'name': 'Kyanja Stage',
      'lat': 0.3625,
      'lng': 32.6089,
      'routes': ['Northern Bypass'],
    },
    {
      'id': 'naalya',
      'name': 'Naalya Stage',
      'lat': 0.3689,
      'lng': 32.6378,
      'routes': ['Northern Bypass', 'Jinja Road'],
    },
    {
      'id': 'kajjansi',
      'name': 'Kajjansi Stage',
      'lat': 0.1892,
      'lng': 32.5234,
      'routes': ['Entebbe Road'],
    },
  ];
}
