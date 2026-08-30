import 'package:equatable/equatable.dart';

class HazardModel extends Equatable {
  final String id;
  final String type; // accident, construction, flood, breakdown, police_checkpoint
  final GeoPoint location;
  final String severity; // low, medium, high
  final String description;
  final String? photoUrl;
  final String reportedBy;
  final DateTime reportedAt;
  final List<String> verifiedBy;
  final String status; // active, resolved, expired
  final DateTime? expiresAt;

  const HazardModel({
    required this.id,
    required this.type,
    required this.location,
    required this.severity,
    required this.description,
    this.photoUrl,
    required this.reportedBy,
    required this.reportedAt,
    required this.verifiedBy,
    required this.status,
    this.expiresAt,
  });

  factory HazardModel.fromJson(Map<String, dynamic> json) {
    return HazardModel(
      id: json['id'] ?? '',
      type: json['type'] ?? 'accident',
      location: GeoPoint.fromJson(json['location']),
      severity: json['severity'] ?? 'medium',
      description: json['description'] ?? '',
      photoUrl: json['photo_url'],
      reportedBy: json['reported_by'] ?? '',
      reportedAt: DateTime.parse(json['reported_at'] ?? DateTime.now().toIso8601String()),
      verifiedBy: List<String>.from(json['verified_by'] ?? []),
      status: json['status'] ?? 'active',
      expiresAt: json['expires_at'] != null 
          ? DateTime.parse(json['expires_at']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'location': location.toJson(),
      'severity': severity,
      'description': description,
      'photo_url': photoUrl,
      'reported_by': reportedBy,
      'reported_at': reportedAt.toIso8601String(),
      'verified_by': verifiedBy,
      'status': status,
      'expires_at': expiresAt?.toIso8601String(),
    };
  }

  bool get isVerified => verifiedBy.length >= 3;
  
  bool get isActive => status == 'active';
  
  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  String get typeDisplayName {
    switch (type) {
      case 'accident':
        return 'Accident';
      case 'construction':
        return 'Construction';
      case 'flood':
        return 'Flood';
      case 'breakdown':
        return 'Vehicle Breakdown';
      case 'police_checkpoint':
        return 'Police Checkpoint';
      default:
        return 'Road Hazard';
    }
  }

  String get severityColor {
    switch (severity) {
      case 'low':
        return '0xFF27AE60'; // Green
      case 'medium':
        return '0xFFF39C12'; // Orange
      case 'high':
        return '0xFFE74C3C'; // Red
      default:
        return '0xFFF39C12'; // Orange
    }
  }

  @override
  List<Object?> get props => [
        id,
        type,
        location,
        severity,
        description,
        photoUrl,
        reportedBy,
        reportedAt,
        verifiedBy,
        status,
        expiresAt,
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

class HazardReportRequest extends Equatable {
  final String type;
  final double latitude;
  final double longitude;
  final String severity;
  final String description;
  final String? photoPath;

  const HazardReportRequest({
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.severity,
    required this.description,
    this.photoPath,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'lat': latitude,
      'lng': longitude,
      'severity': severity,
      'description': description,
    };
  }

  @override
  List<Object?> get props => [
        type,
        latitude,
        longitude,
        severity,
        description,
        photoPath,
      ];
}
