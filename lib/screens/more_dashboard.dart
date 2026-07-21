import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import 'edit_profile_page.dart';

class MoreDashboard extends StatelessWidget {
  const MoreDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final profile = controller.userProfile;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        InkWell(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditProfilePage())),
          child: Row(
            children: [
              Container(
                width: 70, height: 70,
                decoration: const BoxDecoration(color: AppTheme.navy, shape: BoxShape.circle),
                child: const Center(child: Icon(Icons.person_rounded, color: Colors.white, size: 36)),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                    Text(profile.phone, style: const TextStyle(color: AppTheme.muted, fontSize: 14)),
                  ],
                ),
              ),
              const Icon(Icons.edit_outlined, color: AppTheme.teal),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text('Hospital Directory', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              _DirectoryItem(title: 'Ambulance 24/7', value: '9810000456', icon: Icons.emergency_rounded, color: Colors.red),
              const Divider(indent: 70),
              _DirectoryItem(title: 'Reception', value: '061-460232', icon: Icons.call_rounded, color: AppTheme.navy),
              const Divider(indent: 70),
              _DirectoryItem(title: 'Email', value: 'contact@bishnutara.test', icon: Icons.mail_rounded, color: AppTheme.teal),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text('Account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              ListTile(
                onTap: () => HospitalScope.read(context).signOut(),
                title: const Text('Sign Out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
                leading: const IconCircle(icon: Icons.logout_rounded, color: Colors.red),
              ),
            ],
          ),
        ),
        const SizedBox(height: 48),
        const Text('v2.5.0 · Personalized Portal', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 12)),
      ],
    );
  }
}

class _DirectoryItem extends StatelessWidget {
  const _DirectoryItem({required this.title, required this.value, required this.icon, required this.color});
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
      subtitle: Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.ink)),
      leading: IconCircle(icon: icon, color: color),
      trailing: IconButton(onPressed: () {}, icon: const Icon(Icons.call_outlined, color: AppTheme.teal)),
    );
  }
}
