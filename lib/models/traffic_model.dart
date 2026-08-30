import 'package:equatable/equatable.dart';

class TrafficModel extends Equatable {
  final String routeId;
  final DateTime timestamp;
  final double averageSpeedKmh;
  final String densityLevel; // low, medium, high, congested
  final int sampleCount;
  final List<TrafficDataPoint> dataPoints;

  const TrafficModel({
    required this.routeId,
    required this.timestamp,
    required this.averageSpeedKmh,
    required this.densityLevel,
    required this.sampleCount,
    required this.dataPoints,
  });

  factory TrafficModel.fromJson(Map<String, dynamic> json) {
    return TrafficModel(
      routeId: json['route_id'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      averageSpeedKmh: (json['average_speed_kmh'] ?? 0).toDouble(),
      densityLevel: json['density_level'] ?? 'medium',
      sampleCount: json['sample_count'] ?? 0,
      dataPoints: (json['data_points'] as List?)
              ?.map((p) => TrafficDataPoint.fromJson(p)).toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'route_id': routeId,
      'timestamp': timestamp.toIso8601String(),
      'average_speed_kmh': averageSpeedKmh,
      'density_level': densityLevel,
      'sample_count': sampleCount,
      'data_points': dataPoints.map((p) => p.toJson()).toList(),
    };
  }

  bool get isLive {
    final now = DateTime.now();
    final diff = now.difference(timestamp);
    return diff.inMinutes < 10;
  }

  String get densityDisplay {
    switch (densityLevel) {
      case 'low':
        return 'Light Traffic';
      case 'medium':
        return 'Moderate Traffic';
      case 'high':
        return 'Heavy Traffic';
      case 'congested':
        return 'Severe Congestion';
      default:
        return 'Unknown';
    }
  }

  @override
  List<Object?> get props => [
        routeId,
        timestamp,
        averageSpeedKmh,
        densityLevel,
        sampleCount,
        dataPoints,
      ];
}

class TrafficDataPoint extends Equatable {
  final double latitude;
  final double longitude;
  final double speed;
  final DateTime timestamp;

  const TrafficDataPoint({
    required this.latitude,
    required this.longitude,
    required this.speed,
    required this.timestamp,
  });

  factory TrafficDataPoint.fromJson(Map<String, dynamic> json) {
    return TrafficDataPoint(
      latitude: (json['lat'] ?? 0).toDouble(),
      longitude: (json['lng'] ?? 0).toDouble(),
      speed: (json['speed'] ?? 0).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': latitude,
      'lng': longitude,
      'speed': speed,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [latitude, longitude, speed, timestamp];
}

class TrafficReportRequest extends Equatable {
  final String routeId;
  final double latitude;
  final double longitude;
  final double speedKmh;

  const TrafficReportRequest({
    required this.routeId,
    required this.latitude,
    required this.longitude,
    required this.speedKmh,
  });

  Map<String, dynamic> toJson() {
    return {
      'route_id': routeId,
      'lat': latitude,
      'lng': longitude,
      'speed_kmh': speedKmh,
    };
  }

  @override
  List<Object?> get props => [routeId, latitude, longitude, speedKmh];
}

// Traffic history for trend analysis
class TrafficHistory extends Equatable {
  final String routeId;
  final List<HourlyTrafficData> hourlyData;

  const TrafficHistory({
    required this.routeId,
    required this.hourlyData,
  });

  factory TrafficHistory.fromJson(Map<String, dynamic> json) {
    return TrafficHistory(
      routeId: json['route_id'] ?? '',
      hourlyData: (json['hourly_data'] as List?)
              ?.map((d) => HourlyTrafficData.fromJson(d)).toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'route_id': routeId,
      'hourly_data': hourlyData.map((d) => d.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [routeId, hourlyData];
}

class HourlyTrafficData extends Equatable {
  final int hour; // 0-23
  final double averageSpeed;
  final String typicalDensity;
  final int dayOfWeek; // 0=Monday, 6=Sunday

  const HourlyTrafficData({
    required this.hour,
    required this.averageSpeed,
    required this.typicalDensity,
    required this.dayOfWeek,
  });

  factory HourlyTrafficData.fromJson(Map<String, dynamic> json) {
    return HourlyTrafficData(
      hour: json['hour'] ?? 0,
      averageSpeed: (json['average_speed'] ?? 0).toDouble(),
      typicalDensity: json['typical_density'] ?? 'medium',
      dayOfWeek: json['day_of_week'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hour': hour,
      'average_speed': averageSpeed,
      'typical_density': typicalDensity,
      'day_of_week': dayOfWeek,
    };
  }

  bool get isPeakHour {
    return (hour >= 6 && hour <= 9) || (hour >= 17 && hour <= 20);
  }

  @override
  List<Object?> get props => [hour, averageSpeed, typicalDensity, dayOfWeek];
}
