import 'package:equatable/equatable.dart';

class RouteModel extends Equatable {
  final String id;
  final String name;
  final GeoPoint startPoint;
  final GeoPoint endPoint;
  final List<GeoPoint> pathCoordinates;
  final double distanceKm;
  final int estimatedDurationMin;
  final List<String> taxiStages;
  final FareRange fareRange;

  const RouteModel({
    required this.id,
    required this.name,
    required this.startPoint,
    required this.endPoint,
    required this.pathCoordinates,
    required this.distanceKm,
    required this.estimatedDurationMin,
    required this.taxiStages,
    required this.fareRange,
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      startPoint: GeoPoint.fromJson(json['start_point']),
      endPoint: GeoPoint.fromJson(json['end_point']),
      pathCoordinates: (json['path_coordinates'] as List?)
              ?.map((p) => GeoPoint.fromJson(p)).toList() ??
          [],
      distanceKm: (json['distance_km'] ?? 0).toDouble(),
      estimatedDurationMin: json['estimated_duration_min'] ?? 0,
      taxiStages: List<String>.from(json['taxi_stages'] ?? []),
      fareRange: FareRange.fromJson(json['fare_range'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'start_point': startPoint.toJson(),
      'end_point': endPoint.toJson(),
      'path_coordinates': pathCoordinates.map((p) => p.toJson()).toList(),
      'distance_km': distanceKm,
      'estimated_duration_min': estimatedDurationMin,
      'taxi_stages': taxiStages,
      'fare_range': fareRange.toJson(),
    };
  }

  @override
  List<Object?> get props => [
        id,
        name,
        startPoint,
        endPoint,
        distanceKm,
        estimatedDurationMin,
        taxiStages,
        fareRange,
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

class FareRange extends Equatable {
  final FarePeriod peak;
  final FarePeriod offPeak;

  const FareRange({required this.peak, required this.offPeak});

  factory FareRange.fromJson(Map<String, dynamic> json) {
    return FareRange(
      peak: FarePeriod.fromJson(json['peak'] ?? {}),
      offPeak: FarePeriod.fromJson(json['off_peak'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'peak': peak.toJson(),
      'off_peak': offPeak.toJson(),
    };
  }

  @override
  List<Object?> get props => [peak, offPeak];
}

class FarePeriod extends Equatable {
  final int min;
  final int max;

  const FarePeriod({required this.min, required this.max});

  factory FarePeriod.fromJson(Map<String, dynamic> json) {
    return FarePeriod(
      min: json['min'] ?? 0,
      max: json['max'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'min': min,
      'max': max,
    };
  }

  @override
  List<Object?> get props => [min, max];
}
