import 'package:flutter/foundation.dart';
import '../models/traffic_model.dart';
import '../services/api_service.dart';

class TrafficProvider extends ChangeNotifier {
  final ApiService _apiService;
  
  TrafficModel? _currentTraffic;
  Map<String, TrafficModel> _routeTraffic = {};
  bool _isLoading = false;
  String? _error;

  TrafficProvider({ApiService? apiService}) 
      : _apiService = apiService ?? ApiService();

  TrafficModel? get currentTraffic => _currentTraffic;
  Map<String, TrafficModel> get routeTraffic => _routeTraffic;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Get traffic density for a specific route
  Future<void> getTrafficDensity(String routeId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final traffic = await _apiService.getTrafficDensity(routeId);
      _routeTraffic[routeId] = traffic;
      _currentTraffic = traffic;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  /// Submit traffic speed report from user
  Future<void> submitTrafficReport(TrafficReportRequest request) async {
    try {
      await _apiService.submitTrafficReport(request);
      // Refresh traffic data after submission
      await getTrafficDensity(request.routeId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  /// Get traffic history for a route
  Future<TrafficHistory> getTrafficHistory(String routeId, DateTime date) async {
    try {
      return await _apiService.getTrafficHistory(routeId, date);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  /// Get all active route traffic
  Future<void> getAllRouteTraffic() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final routes = [
        'northern_bypass',
        'jinja_road',
        'entebbe_expressway',
        'kampala_entebbe',
        'lugard_avenue',
        'bombo_road',
      ];

      for (final routeId in routes) {
        try {
          final traffic = await _apiService.getTrafficDensity(routeId);
          _routeTraffic[routeId] = traffic;
        } catch (e) {
          // Continue with other routes even if one fails
          debugPrint('Failed to get traffic for $routeId: $e');
        }
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clear cached traffic data
  void clearCache() {
    _routeTraffic.clear();
    _currentTraffic = null;
    notifyListeners();
  }

  /// Check if traffic is live (updated within last 10 minutes)
  bool isTrafficLive(String routeId) {
    final traffic = _routeTraffic[routeId];
    if (traffic == null) return false;
    return traffic.isLive;
  }

  /// Get density color code for UI
  String getDensityColor(String densityLevel) {
    switch (densityLevel) {
      case 'low':
        return '0xFF27AE60'; // Green
      case 'medium':
        return '0xFFF39C12'; // Orange
      case 'high':
        return '0xFFE67E22'; // Dark Orange
      case 'congested':
        return '0xFFE74C3C'; // Red
      default:
        return '0xFF95A5A6'; // Grey
    }
  }
}
