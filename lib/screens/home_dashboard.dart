import 'package:flutter/material.dart';
import '../domain/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import 'booking_form_page.dart';
import 'patient_features.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(color: AppTheme.navy, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.local_hospital_rounded, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bishnu Tara', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: -0.5)),
                  Text('Memorial Hospital', style: TextStyle(color: AppTheme.muted, fontSize: 12, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            IconButton(onPressed: () => _showMsg(context), icon: const Icon(Icons.search_rounded)),
            IconButton(onPressed: () => _showMsg(context), icon: const Icon(Icons.notifications_none_rounded)),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [AppTheme.navy, AppTheme.navy.withValues(alpha: 0.85)]),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello, ${controller.userProfile.name.split(' ').first}!', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              const Text('Your health is our priority.', style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => controller.setTabIndex(3),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppTheme.navy, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('Book an Appointment', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const _SectionHeader(title: 'Quick Actions'),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          mainAxisSpacing: 20,
          crossAxisSpacing: 10,
          children: [
            _ActionIcon(icon: Icons.calendar_today_rounded, label: 'OPD', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OPDPage()))),
            _ActionIcon(icon: Icons.monitor_heart_rounded, label: 'Vitals', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const VitalsPage()))),
            _ActionIcon(icon: Icons.medication_rounded, label: 'Medicines', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PharmacyPage()))),
            _ActionIcon(icon: Icons.description_rounded, label: 'Reports', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LabReportsPage()))),
            _ActionIcon(icon: Icons.receipt_long_rounded, label: 'Receipts', onTap: () => controller.setTabIndex(3)),
            _ActionIcon(icon: Icons.local_offer_rounded, label: 'Offers', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OffersPage()))),
            _ActionIcon(icon: Icons.vaccines_rounded, label: 'Vaccines', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const VaccinesPage()))),
            _ActionIcon(icon: Icons.history_edu_rounded, label: 'Records', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HealthRecordsPage()))),
          ],
        ),
        const SizedBox(height: 32),
        const _SectionHeader(title: 'Our Specialities'),
        const SizedBox(height: 16),
        SizedBox(
          height: 110,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: controller.specialties.length,
            separatorBuilder: (_, __) => const SizedBox(width: 15),
            itemBuilder: (context, index) {
              final s = controller.specialties[index];
              return InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DoctorListPage(specialty: s))),
                child: Column(
                  children: [
                    Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppTheme.teal.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(s.icon, color: AppTheme.teal, size: 28)),
                    const SizedBox(height: 8),
                    Text(s.name, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 32),
        const _SectionHeader(title: 'Health Blogs', action: 'View all'),
        const SizedBox(height: 16),
        ...controller.healthBlogs.map((blog) => _BlogCard(blog: blog)),
      ],
    );
  }

  void _showMsg(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Section updated with latest hospital data.')));
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.action});
  final String title;
  final String? action;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
        if (action != null)
          TextButton(onPressed: () {}, child: Text(action!, style: const TextStyle(color: AppTheme.teal, fontWeight: FontWeight.w700))),
      ],
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))]),
            child: Icon(icon, color: AppTheme.navy, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.ink)),
        ],
      ),
    );
  }
}

class DoctorListPage extends StatelessWidget {
  const DoctorListPage({super.key, required this.specialty});
  final Specialty specialty;
  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final filtered = controller.doctors.where((d) => d.specialtyId == specialty.id).toList();
    return Scaffold(
      appBar: AppBar(title: Text(specialty.name)),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: filtered.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final doctor = filtered[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60, height: 60,
                        decoration: BoxDecoration(color: AppTheme.teal.withValues(alpha: 0.1), shape: BoxShape.circle),
                        child: const Icon(Icons.person_rounded, color: AppTheme.teal, size: 30),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doctor.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                            Text(doctor.role, style: const TextStyle(color: AppTheme.muted, fontSize: 14)),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                Text(' ${doctor.rating}', style: const TextStyle(fontWeight: FontWeight.w800)),
                                const SizedBox(width: 12),
                                Text(doctor.experience, style: const TextStyle(color: AppTheme.muted, fontSize: 12, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(doctor.description, style: const TextStyle(color: AppTheme.ink, height: 1.4, fontSize: 13)),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => BookingFormPage(doctor: doctor))),
                      style: ElevatedButton.styleFrom(backgroundColor: AppTheme.navy, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: const Text('Register Appointment'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BlogCard extends StatelessWidget {
  const _BlogCard({required this.blog});
  final HealthBlog blog;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(blog.imageUrl, height: 160, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 160, color: AppTheme.canvas, child: const Center(child: Icon(Icons.image_outlined)))),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(blog.category, style: const TextStyle(color: AppTheme.teal, fontWeight: FontWeight.w800, fontSize: 12)),
                    Text(blog.readTime, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(blog.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
