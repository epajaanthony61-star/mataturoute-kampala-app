import 'package:flutter/material.dart';

class Formatters {
  /// Format UGX currency
  static String formatCurrency(int amount, {bool showSymbol = true}) {
    final formatted = amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
    
    if (showSymbol) {
      return 'UGX $formatted';
    }
    return formatted;
  }

  /// Format time duration
  static String formatDuration(int minutes) {
    if (minutes < 60) {
      return '$minutes min';
    } else {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;
      if (remainingMinutes == 0) {
        return '$hours hr${hours > 1 ? 's' : ''}';
      }
      return '$hours hr ${remainingMinutes} min';
    }
  }

  /// Format distance
  static String formatDistance(double kilometers) {
    if (kilometers < 1) {
      return '${(kilometers * 1000).toStringAsFixed(0)} m';
    }
    return '${kilometers.toStringAsFixed(1)} km';
  }

  /// Format relative time
  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hr ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }

  /// Check if current time is peak hour
  static bool isPeakHour() {
    final hour = DateTime.now().hour;
    return (hour >= 6 && hour <= 9) || (hour >= 17 && hour <= 20);
  }

  /// Get peak period label
  static String getPeakPeriodLabel() {
    return isPeakHour() ? 'Peak Hours' : 'Off-Peak';
  }

  /// Format hazard type to display name
  static String formatHazardType(String type) {
    switch (type) {
      case 'accident':
        return 'Accident';
      case 'construction':
        return 'Construction';
      case 'flood':
        return 'Flooding';
      case 'breakdown':
        return 'Vehicle Breakdown';
      case 'police_checkpoint':
        return 'Police Checkpoint';
      default:
        return 'Road Hazard';
    }
  }

  /// Format traffic density level
  static String formatTrafficDensity(String level) {
    switch (level) {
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

  /// Parse time string to DateTime
  static DateTime? parseTime(String timeString) {
    try {
      return DateTime.parse(timeString);
    } catch (e) {
      return null;
    }
  }

  /// Validate coordinates
  static bool isValidCoordinates(double lat, double lng) {
    return lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180;
  }

  /// Calculate distance between two points (Haversine formula)
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371; // km
    
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    
    final a = 
      _sin2(dLat / 2) +
      _cos(lat1) * _cos(lat2) * _sin2(dLon / 2);
    
    final c = 2 * _atan2(_sqrt(a), _sqrt(1 - a));
    
    return earthRadius * c;
  }

  static double _toRadians(double degrees) => degrees * (3.141592653589793 / 180);
  static double _sin2(double x) {
    final sin = x - (x * x * x) / 6 + (x * x * x * x * x) / 120;
    return sin * sin;
  }
  static double _cos(double x) {
    final rad = _toRadians(x);
    return 1 - (rad * rad) / 2 + (rad * rad * rad * rad) / 24;
  }
  static double _sqrt(double x) => x > 0 ? x * 0.5 + 0.5 : 0;
  static double _atan2(double y, double x) => x != 0 ? y / x : 0;
}
