import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/map_screen.dart';
import '../screens/route_planner_screen.dart';
import '../screens/fare_checker_screen.dart';
import '../screens/report_hazard_screen.dart';
import '../screens/stage_finder_screen.dart';
import '../screens/settings_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String map = '/map';
  static const String routePlanner = '/route-planner';
  static const String fareChecker = '/fare-checker';
  static const String reportHazard = '/report-hazard';
  static const String stageFinder = '/stage-finder';
  static const String settings = '/settings';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case map:
        return MaterialPageRoute(
          builder: (_) => const MapScreen(),
          settings: settings,
        );
      case routePlanner:
        return MaterialPageRoute(
          builder: (_) => const RoutePlannerScreen(),
          settings: settings,
        );
      case fareChecker:
        return MaterialPageRoute(
          builder: (_) => const FareCheckerScreen(),
          settings: settings,
        );
      case reportHazard:
        return MaterialPageRoute(
          builder: (_) => const ReportHazardScreen(),
          settings: settings,
        );
      case stageFinder:
        return MaterialPageRoute(
          builder: (_) => const StageFinderScreen(),
          settings: settings,
        );
      case settings:
        return MaterialPageRoute(
          builder: (_) => const SettingsScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
