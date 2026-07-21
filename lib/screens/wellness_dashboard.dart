import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class WellnessDashboard extends StatelessWidget {
  const WellnessDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        const Text('Wellness', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1)),
        const Text('Invest in your future self.', style: TextStyle(color: AppTheme.muted, fontSize: 16)),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.teal.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppTheme.teal.withValues(alpha: 0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.auto_awesome_rounded, color: AppTheme.teal),
                  SizedBox(width: 8),
                  Text('Daily Tip', style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.teal)),
                ],
              ),
              const SizedBox(height: 12),
              const Text('Drink at least 8 glasses of water today to keep your heart and kidneys happy.',
                  style: TextStyle(fontSize: 16, height: 1.4, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text('Health Packages', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        ...controller.wellnessPackages.map((package) => _PackageCard(package: package)),
      ],
    );
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({required this.package});
  final dynamic package;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(package.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
                Text(formatCurrency(package.price), style: const TextStyle(color: AppTheme.navy, fontWeight: FontWeight.w900, fontSize: 18)),
              ],
            ),
            const SizedBox(height: 8),
            Text(package.description, style: const TextStyle(color: AppTheme.muted, fontSize: 14)),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: (package.includes as List<String>).map((item) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: AppTheme.canvas, borderRadius: BorderRadius.circular(8)),
                child: Text(item, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
              )).toList(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _confirmBooking(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.navy,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Book Package'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmBooking(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Book Wellness Package'),
        content: Text('Do you want to book the ${package.name} for tomorrow? Our team will contact you for confirmation.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Package booking request sent!')));
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}
