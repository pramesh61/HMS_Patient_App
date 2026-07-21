import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import 'chat_page.dart';
import 'home_dashboard.dart';
import 'wellness_dashboard.dart';
import 'emergency_dashboard.dart';
import 'appointment_dashboard.dart';
import 'more_dashboard.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final tabs = [
      const HomeDashboard(),
      const WellnessDashboard(),
      const EmergencyDashboard(),
      const AppointmentDashboard(),
      const MoreDashboard(),
    ];

    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: tabs[controller.activeTabIndex],
        ),
      ),
      floatingActionButton: controller.activeTabIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChatPage())),
              icon: const Icon(Icons.forum_outlined),
              label: const Text('Support'),
              backgroundColor: AppTheme.navy,
              foregroundColor: Colors.white,
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: controller.activeTabIndex,
        onDestinationSelected: (index) => controller.setTabIndex(index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.spa_outlined), selectedIcon: Icon(Icons.spa_rounded), label: 'Wellness'),
          NavigationDestination(icon: Icon(Icons.emergency_outlined), selectedIcon: Icon(Icons.emergency_rounded), label: 'Emergency'),
          NavigationDestination(icon: Icon(Icons.calendar_today_outlined), selectedIcon: Icon(Icons.calendar_today_rounded), label: 'Appointment'),
          NavigationDestination(icon: Icon(Icons.more_horiz_rounded), selectedIcon: Icon(Icons.more_rounded), label: 'More'),
        ],
      ),
    );
  }
}
