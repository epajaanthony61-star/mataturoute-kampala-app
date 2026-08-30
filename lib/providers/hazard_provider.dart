import 'package:flutter/foundation.dart';
import '../models/hazard_model.dart';
import '../services/api_service.dart';

class HazardProvider extends ChangeNotifier {
  final ApiService _apiService;
  
  List<HazardModel> _activeHazards = [];
  List<HazardModel> _nearbyHazards = [];
  bool _isLoading = false;
  String? _error;

  HazardProvider({ApiService? apiService}) 
      : _apiService = apiService ?? ApiService();

  List<HazardModel> get activeHazards => _activeHazards;
  List<HazardModel> get nearbyHazards => _nearbyHazards;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Get all active hazards
  Future<void> getActiveHazards() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final hazards = await _apiService.getActiveHazards();
      _activeHazards = hazards.where((h) => h.isActive).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  /// Get hazards near a location
  Future<void> getNearbyHazards({
    required double latitude,
    required double longitude,
    double radiusKm = 5.0,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final hazards = await _apiService.getNearbyHazards(
        latitude: latitude,
        longitude: longitude,
        radiusKm: radiusKm,
      );
      _nearbyHazards = hazards.where((h) => h.isActive).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  /// Submit a new hazard report
  Future<void> submitHazardReport(HazardReportRequest request) async {
    try {
      await _apiService.submitHazardReport(request);
      // Refresh hazard lists
      await getActiveHazards();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  /// Verify a hazard report
  Future<void> verifyHazard(String hazardId) async {
    try {
      await _apiService.verifyHazard(hazardId);
      // Refresh hazard lists
      await getActiveHazards();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  /// Resolve/close a hazard report
  Future<void> resolveHazard(String hazardId) async {
    try {
      await _apiService.resolveHazard(hazardId);
      // Refresh hazard lists
      await getActiveHazards();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  /// Filter hazards by type
  List<HazardModel> filterByType(String type) {
    return _activeHazards.where((h) => h.type == type).toList();
  }

  /// Filter hazards by severity
  List<HazardModel> filterBySeverity(String severity) {
    return _activeHazards.where((h) => h.severity == severity).toList();
  }

  /// Get hazard count by type
  Map<String, int> getHazardCountByType() {
    final Map<String, int> counts = {};
    for (final hazard in _activeHazards) {
      counts[hazard.type] = (counts[hazard.type] ?? 0) + 1;
    }
    return counts;
  }

  /// Check if user can verify a hazard
  bool canVerifyHazard(HazardModel hazard, String userId) {
    return hazard.isActive && !hazard.verifiedBy.contains(userId);
  }

  /// Get hazards sorted by severity
  List<HazardModel> getHazardsBySeverity() {
    final severityOrder = {'high': 0, 'medium': 1, 'low': 2};
    final sorted = List<HazardModel>.from(_activeHazards);
    sorted.sort((a, b) {
      return (severityOrder[a.severity] ?? 3)
          .compareTo(severityOrder[b.severity] ?? 3);
    });
    return sorted;
  }

  /// Clear cached hazard data
  void clearCache() {
    _activeHazards.clear();
    _nearbyHazards.clear();
    notifyListeners();
  }

  /// Get icon for hazard type
  String getHazardIcon(String type) {
    switch (type) {
      case 'accident':
        return '🚗';
      case 'construction':
        return '🚧';
      case 'flood':
        return '🌊';
      case 'breakdown':
        return '🔧';
      case 'police_checkpoint':
        return '👮';
      default:
        return '⚠️';
    }
  }
}
