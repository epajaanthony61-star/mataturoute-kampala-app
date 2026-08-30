import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/constants.dart';
import '../models/traffic_model.dart';
import '../models/fare_model.dart';
import '../models/hazard_model.dart';
import '../models/stage_model.dart';

class ApiService {
  final String baseUrl;
  final http.Client _client;

  ApiService({this.baseUrl = AppConstants.baseUrl, http.Client? client})
      : _client = client ?? http.Client();

  // ==================== Traffic Endpoints ====================

  /// Get traffic density for a route
  Future<TrafficModel> getTrafficDensity(String routeId) async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/traffic/density?route=$routeId'),
      );

      if (response.statusCode == 200) {
        return TrafficModel.fromJson(json.decode(response.body));
      } else {
        throw ApiException('Failed to get traffic density: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Submit traffic speed report
  Future<void> submitTrafficReport(TrafficReportRequest request) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/traffic/report'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(request.toJson()),
      );

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw ApiException('Failed to submit traffic report: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Get traffic history
  Future<TrafficHistory> getTrafficHistory(String routeId, DateTime date) async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/traffic/history?route=$routeId&date=${date.toIso8601String().split('T')[0]}'),
      );

      if (response.statusCode == 200) {
        return TrafficHistory.fromJson(json.decode(response.body));
      } else {
        throw ApiException('Failed to get traffic history: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  // ==================== Fare Endpoints ====================

  /// Get fare estimate
  Future<FareEstimate> getFareEstimate({
    required String fromStage,
    required String toStage,
    String? routeId,
  }) async {
    try {
      final params = {
        'from_stage': fromStage,
        'to_stage': toStage,
        if (routeId != null) 'route_id': routeId,
      };

      final uri = Uri.parse('$baseUrl${AppConstants.apiVersion}/fares/estimate')
          .replace(queryParameters: params);

      final response = await _client.get(uri);

      if (response.statusCode == 200) {
        return FareEstimate.fromJson(json.decode(response.body));
      } else {
        throw ApiException('Failed to get fare estimate: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Submit fare report
  Future<void> submitFare(FareModel fare) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/fares/submit'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(fare.toJson()),
      );

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw ApiException('Failed to submit fare: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Get fare ranges for a route
  Future<FareEstimate> getFareRanges(String routeId) async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/fares/ranges?route=$routeId'),
      );

      if (response.statusCode == 200) {
        return FareEstimate.fromJson(json.decode(response.body));
      } else {
        throw ApiException('Failed to get fare ranges: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  // ==================== Hazard Endpoints ====================

  /// Get active hazards
  Future<List<HazardModel>> getActiveHazards() async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/hazards/active'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((h) => HazardModel.fromJson(h)).toList();
      } else {
        throw ApiException('Failed to get active hazards: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Get nearby hazards
  Future<List<HazardModel>> getNearbyHazards({
    required double latitude,
    required double longitude,
    double radiusKm = 5.0,
  }) async {
    try {
      final response = await _client.get(
        Uri.parse(
          '$baseUrl${AppConstants.apiVersion}/hazards/nearby?'
          'lat=$latitude&lng=$longitude&radius=$radiusKm',
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((h) => HazardModel.fromJson(h)).toList();
      } else {
        throw ApiException('Failed to get nearby hazards: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Submit hazard report
  Future<void> submitHazardReport(HazardReportRequest request) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/hazards/report'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(request.toJson()),
      );

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw ApiException('Failed to submit hazard report: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Verify hazard
  Future<void> verifyHazard(String hazardId) async {
    try {
      final response = await _client.put(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/hazards/verify/$hazardId'),
      );

      if (response.statusCode != 200) {
        throw ApiException('Failed to verify hazard: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Resolve hazard
  Future<void> resolveHazard(String hazardId) async {
    try {
      final response = await _client.put(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/hazards/resolve/$hazardId'),
      );

      if (response.statusCode != 200) {
        throw ApiException('Failed to resolve hazard: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  // ==================== Stage Endpoints ====================

  /// Get nearby taxi stages
  Future<List<StageModel>> getNearbyStages({
    required double latitude,
    required double longitude,
    double radiusKm = 2.0,
  }) async {
    try {
      final response = await _client.get(
        Uri.parse(
          '$baseUrl${AppConstants.apiVersion}/stages/nearby?'
          'lat=$latitude&lng=$longitude&radius=$radiusKm',
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((s) => StageModel.fromJson(s)).toList();
      } else {
        throw ApiException('Failed to get nearby stages: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Get stage details
  Future<StageModel> getStageDetails(String stageId) async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl${AppConstants.apiVersion}/stages/$stageId'),
      );

      if (response.statusCode == 200) {
        return StageModel.fromJson(json.decode(response.body));
      } else {
        throw ApiException('Failed to get stage details: ${response.statusCode}');
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: $e');
    }
  }

  /// Dispose HTTP client
  void dispose() {
    _client.close();
  }
}

// Custom API Exception
class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => 'ApiException: $message';
}
