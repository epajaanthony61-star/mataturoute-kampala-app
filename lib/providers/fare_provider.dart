import 'package:flutter/foundation.dart';
import '../models/fare_model.dart';
import '../services/api_service.dart';

class FareProvider extends ChangeNotifier {
  final ApiService _apiService;
  
  FareEstimate? _currentEstimate;
  List<FareModel> _recentFares = [];
  Map<String, FareEstimate> _routeFares = {};
  bool _isLoading = false;
  String? _error;

  FareProvider({ApiService? apiService}) 
      : _apiService = apiService ?? ApiService();

  FareEstimate? get currentEstimate => _currentEstimate;
  List<FareModel> get recentFares => _recentFares;
  Map<String, FareEstimate> get routeFares => _routeFares;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Get fare estimate for a route
  Future<void> getFareEstimate({
    required String fromStage,
    required String toStage,
    String? routeId,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final estimate = await _apiService.getFareEstimate(
        fromStage: fromStage,
        toStage: toStage,
        routeId: routeId,
      );
      _currentEstimate = estimate;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  /// Submit a fare report
  Future<void> submitFareReport(FareModel fare) async {
    try {
      await _apiService.submitFare(fare);
      // Refresh relevant data
      if (_currentEstimate != null) {
        await getFareEstimate(
          fromStage: _currentEstimate!.fromStage,
          toStage: _currentEstimate!.toStage,
        );
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  /// Get fare ranges for a specific route
  Future<void> getRouteFareRanges(String routeId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final fares = await _apiService.getFareRanges(routeId);
      _routeFares[routeId] = fares;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  /// Get recent fare submissions
  Future<void> getRecentFares({int limit = 20}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // This would be implemented in the API service
      _recentFares = []; // Placeholder
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Check if current time is peak hour
  bool get isPeakHour {
    final hour = DateTime.now().hour;
    return (hour >= 6 && hour <= 9) || (hour >= 17 && hour <= 20);
  }

  /// Get current period label
  String get currentPeriodLabel => isPeakHour ? 'Peak Hours' : 'Off-Peak';

  /// Calculate average fare from estimates
  int calculateAverageFare(FareEstimate estimate) {
    if (isPeakHour) {
      return (estimate.peakMin + estimate.peakMax) ~/ 2;
    } else {
      return (estimate.offPeakMin + estimate.offPeakMax) ~/ 2;
    }
  }

  /// Format fare for display
  String formatFare(int fareUgx) {
    return 'UGX ${fareUgx.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    )}';
  }

  /// Clear cached fare data
  void clearCache() {
    _routeFares.clear();
    _currentEstimate = null;
    _recentFares.clear();
    notifyListeners();
  }
}
