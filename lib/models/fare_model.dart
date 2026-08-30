import 'package:equatable/equatable.dart';

class FareModel extends Equatable {
  final String id;
  final String routeId;
  final String fromStage;
  final String toStage;
  final int fareUgx;
  final String timePeriod; // 'peak' or 'off_peak'
  final String vehicleType; // 'taxi', 'matatu', 'boda'
  final DateTime reportedAt;
  final int verifiedCount;
  final String userId;

  const FareModel({
    required this.id,
    required this.routeId,
    required this.fromStage,
    required this.toStage,
    required this.fareUgx,
    required this.timePeriod,
    required this.vehicleType,
    required this.reportedAt,
    required this.verifiedCount,
    required this.userId,
  });

  factory FareModel.fromJson(Map<String, dynamic> json) {
    return FareModel(
      id: json['id'] ?? '',
      routeId: json['route_id'] ?? '',
      fromStage: json['from_stage'] ?? '',
      toStage: json['to_stage'] ?? '',
      fareUgx: json['fare_ugx'] ?? 0,
      timePeriod: json['time_period'] ?? 'off_peak',
      vehicleType: json['vehicle_type'] ?? 'taxi',
      reportedAt: DateTime.parse(json['reported_at'] ?? DateTime.now().toIso8601String()),
      verifiedCount: json['verified_count'] ?? 0,
      userId: json['user_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'route_id': routeId,
      'from_stage': fromStage,
      'to_stage': toStage,
      'fare_ugx': fareUgx,
      'time_period': timePeriod,
      'vehicle_type': vehicleType,
      'reported_at': reportedAt.toIso8601String(),
      'verified_count': verifiedCount,
      'user_id': userId,
    };
  }

  bool get isPeak => timePeriod == 'peak';

  String get formattedFare => 'UGX ${fareUgx.toString()}';

  @override
  List<Object?> get props => [
        id,
        routeId,
        fromStage,
        toStage,
        fareUgx,
        timePeriod,
        vehicleType,
        reportedAt,
        verifiedCount,
        userId,
      ];
}

class FareEstimate extends Equatable {
  final String routeName;
  final String fromStage;
  final String toStage;
  final int peakMin;
  final int peakMax;
  final int offPeakMin;
  final int offPeakMax;
  final int sampleCount;
  final DateTime lastUpdated;

  const FareEstimate({
    required this.routeName,
    required this.fromStage,
    required this.toStage,
    required this.peakMin,
    required this.peakMax,
    required this.offPeakMin,
    required this.offPeakMax,
    required this.sampleCount,
    required this.lastUpdated,
  });

  factory FareEstimate.fromJson(Map<String, dynamic> json) {
    return FareEstimate(
      routeName: json['route_name'] ?? '',
      fromStage: json['from_stage'] ?? '',
      toStage: json['to_stage'] ?? '',
      peakMin: json['peak_min'] ?? 0,
      peakMax: json['peak_max'] ?? 0,
      offPeakMin: json['off_peak_min'] ?? 0,
      offPeakMax: json['off_peak_max'] ?? 0,
      sampleCount: json['sample_count'] ?? 0,
      lastUpdated: DateTime.parse(json['last_updated'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'route_name': routeName,
      'from_stage': fromStage,
      'to_stage': toStage,
      'peak_min': peakMin,
      'peak_max': peakMax,
      'off_peak_min': offPeakMin,
      'off_peak_max': offPeakMax,
      'sample_count': sampleCount,
      'last_updated': lastUpdated.toIso8601String(),
    };
  }

  int getCurrentFareRange() {
    final hour = DateTime.now().hour;
    final isPeak = (hour >= 6 && hour <= 9) || (hour >= 17 && hour <= 20);
    
    if (isPeak) {
      return (peakMin + peakMax) ~/ 2;
    } else {
      return (offPeakMin + offPeakMax) ~/ 2;
    }
  }

  String getCurrentFareDisplay() {
    final hour = DateTime.now().hour;
    final isPeak = (hour >= 6 && hour <= 9) || (hour >= 17 && hour <= 20);
    
    if (isPeak) {
      return 'UGX ${peakMin.toLocaleString()} - ${peakMax.toLocaleString()} (Peak)';
    } else {
      return 'UGX ${offPeakMin.toLocaleString()} - ${offPeakMax.toLocaleString()} (Off-Peak)';
    }
  }

  @override
  List<Object?> get props => [
        routeName,
        fromStage,
        toStage,
        peakMin,
        peakMax,
        offPeakMin,
        offPeakMax,
        sampleCount,
        lastUpdated,
      ];
}

extension on int {
  String toLocaleString() {
    return toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }
}
