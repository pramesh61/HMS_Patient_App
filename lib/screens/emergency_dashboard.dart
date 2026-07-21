import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EmergencyDashboard extends StatelessWidget {
  const EmergencyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const Icon(Icons.emergency_rounded, color: Colors.red, size: 80),
        const SizedBox(height: 20),
        const Text('Emergency', textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
        const Text('Get help instantly when it matters most.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 16)),
        const SizedBox(height: 40),
        _EmergencyAction(
          icon: Icons.call_rounded,
          title: 'Call Ambulance',
          subtitle: '981-XXXXXXX',
          color: Colors.red,
          onTap: () => _showEmergencyDialog(context, 'Ambulance Call', 'Simulating call to 981-XXXXXXX. An ambulance will be dispatched to your location.'),
        ),
        const SizedBox(height: 16),
        _EmergencyAction(
          icon: Icons.local_hospital_rounded,
          title: 'ER Admission',
          subtitle: 'Instant registration for ER',
          color: AppTheme.navy,
          onTap: () => _showEmergencyDialog(context, 'ER Pre-Admission', 'Instant registration complete. Please proceed to the ER entrance. Your digital file is ready.'),
        ),
        const SizedBox(height: 16),
        _EmergencyAction(
          icon: Icons.location_on_rounded,
          title: 'Locate Hospital',
          subtitle: 'Find directions to nearest ER',
          color: AppTheme.teal,
          onTap: () => _showEmergencyDialog(context, 'Directions', 'Opening maps for directions to Bishnu Tara Memorial Hospital...'),
        ),
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.red.withValues(alpha: 0.1)),
          ),
          child: const Column(
            children: [
              Text('Emergency SOS', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w900, fontSize: 18)),
              SizedBox(height: 8),
              Text('Hold the button below for 3 seconds to alert your emergency contacts and the hospital.',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 14, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }

  void _showEmergencyDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Dismiss')),
        ],
      ),
    );
  }
}

class _EmergencyAction extends StatelessWidget {
  const _EmergencyAction({required this.icon, required this.title, required this.subtitle, required this.color, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 30),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        subtitle: Text(subtitle, style: const TextStyle(color: AppTheme.muted)),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
