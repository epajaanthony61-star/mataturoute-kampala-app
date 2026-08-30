import 'package:flutter/material.dart';
import '../config/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MatatuRoute Kampala'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Navigate to notifications
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            _buildWelcomeSection(),
            const SizedBox(height: 24),
            
            // Quick Actions Grid
            _buildQuickActions(context),
            const SizedBox(height: 24),
            
            // Live Traffic Overview
            _buildTrafficOverview(context),
            const SizedBox(height: 24),
            
            // Recent Hazards
            _buildRecentHazards(context),
            const SizedBox(height: 24),
            
            // Popular Routes
            _buildPopularRoutes(context),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.route),
            label: 'Routes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: 'Fares',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        onTap: (index) {
          _navigateToScreen(context, index);
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showReportOptions(context);
        },
        icon: const Icon(Icons.add),
        label: const Text('Report'),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    final hour = DateTime.now().hour;
    String greeting;
    if (hour < 12) {
      greeting = 'Good Morning';
    } else if (hour < 17) {
      greeting = 'Good Afternoon';
    } else {
      greeting = 'Good Evening';
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            greeting,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Navigate Kampala with real-time traffic\nand fare information',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.traffic, size: 20, color: Colors.black),
                      const SizedBox(width: 8),
                      const Text(
                        'Live Traffic',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.local_taxi, size: 20, color: Colors.black),
                      const SizedBox(width: 8),
                      const Text(
                        'Check Fares',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            _QuickActionCard(
              icon: Icons.map,
              title: 'View Map',
              subtitle: 'Live traffic overlay',
              color: AppTheme.infoColor,
              onTap: () => Navigator.pushNamed(context, '/map'),
            ),
            _QuickActionCard(
              icon: Icons.attach_money,
              title: 'Check Fares',
              subtitle: 'Peak vs Off-Peak',
              color: AppTheme.successColor,
              onTap: () => Navigator.pushNamed(context, '/fare-checker'),
            ),
            _QuickActionCard(
              icon: Icons.warning,
              title: 'Report Hazard',
              subtitle: 'Accidents, floods, etc.',
              color: AppTheme.errorColor,
              onTap: () => Navigator.pushNamed(context, '/report-hazard'),
            ),
            _QuickActionCard(
              icon: Icons.bus_stop,
              title: 'Find Stages',
              subtitle: 'Nearby taxi stages',
              color: AppTheme.matatuColor,
              onTap: () => Navigator.pushNamed(context, '/stage-finder'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTrafficOverview(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Live Traffic',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/map'),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildTrafficCard(
          routeName: 'Northern Bypass',
          densityLevel: 'medium',
          averageSpeed: 35,
          color: AppTheme.trafficMedium,
        ),
        const SizedBox(height: 8),
        _buildTrafficCard(
          routeName: 'Jinja Road',
          densityLevel: 'high',
          averageSpeed: 20,
          color: AppTheme.trafficHigh,
        ),
        const SizedBox(height: 8),
        _buildTrafficCard(
          routeName: 'Entebbe Expressway',
          densityLevel: 'low',
          averageSpeed: 65,
          color: AppTheme.trafficLow,
        ),
      ],
    );
  }

  Widget _buildTrafficCard({
    required String routeName,
    required String densityLevel,
    required int averageSpeed,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    routeName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$averageSpeed km/h avg • ${_getDensityText(densityLevel)}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  String _getDensityText(String level) {
    switch (level) {
      case 'low':
        return 'Light Traffic';
      case 'medium':
        return 'Moderate';
      case 'high':
        return 'Heavy Traffic';
      case 'congested':
        return 'Congested';
      default:
        return 'Unknown';
    }
  }

  Widget _buildRecentHazards(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Hazards',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildHazardCard(
          type: 'Accident',
          location: 'Jinja Road, near Nakawa',
          time: '15 min ago',
          icon: '🚗',
          severity: 'high',
        ),
        const SizedBox(height: 8),
        _buildHazardCard(
          type: 'Construction',
          location: 'Northern Bypass, Naalya',
          time: '32 min ago',
          icon: '🚧',
          severity: 'medium',
        ),
      ],
    );
  }

  Widget _buildHazardCard({
    required String type,
    required String location,
    required String time,
    required String icon,
    required String severity,
  }) {
    Color severityColor;
    switch (severity) {
      case 'high':
        severityColor = AppTheme.errorColor;
        break;
      case 'medium':
        severityColor = AppTheme.warningColor;
        break;
      default:
        severityColor = AppTheme.successColor;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: severityColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(icon, style: const TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    time,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularRoutes(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Popular Routes',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _buildRouteTile(
          from: 'Kampala Road',
          to: 'Ntinda',
          fare: 'UGX 2,500 - 3,500',
          duration: '25-35 min',
        ),
        _buildRouteTile(
          from: 'Wandegeya',
          to: 'Entebbe',
          fare: 'UGX 15,000 - 20,000',
          duration: '50-70 min',
        ),
        _buildRouteTile(
          from: 'Old Taxi Park',
          to: 'Naalya',
          fare: 'UGX 3,000 - 4,000',
          duration: '30-40 min',
        ),
      ],
    );
  }

  Widget _buildRouteTile({
    required String from,
    required String to,
    required String fare,
    required String duration,
  }) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: AppTheme.primaryColor,
          child: Icon(Icons.directions_bus, color: Colors.black),
        ),
        title: Text(
          '$from → $to',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              Text(
                fare,
                style: const TextStyle(color: AppTheme.successColor),
              ),
              const SizedBox(width: 12),
              Text(
                duration,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, '/route-planner'),
      ),
    );
  }

  void _navigateToScreen(BuildContext context, int index) {
    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        Navigator.pushNamed(context, '/map');
        break;
      case 2:
        Navigator.pushNamed(context, '/route-planner');
        break;
      case 3:
        Navigator.pushNamed(context, '/fare-checker');
        break;
      case 4:
        Navigator.pushNamed(context, '/settings');
        break;
    }
  }

  void _showReportOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.warning, color: AppTheme.errorColor),
                title: const Text('Report Road Hazard'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/report-hazard');
                },
              ),
              ListTile(
                leading: const Icon(Icons.attach_money, color: AppTheme.successColor),
                title: const Text('Submit Fare Report'),
                onTap: () {
                  Navigator.pop(context);
                  // Navigate to fare submission
                },
              ),
              ListTile(
                leading: const Icon(Icons.traffic, color: AppTheme.infoColor),
                title: const Text('Update Traffic'),
                onTap: () {
                  Navigator.pop(context);
                  // Submit traffic update
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
