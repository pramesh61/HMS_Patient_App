import 'package:flutter/material.dart';
import '../domain/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class OPDPage extends StatelessWidget {
  const OPDPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final sessions = controller.opdSessions;
    return Scaffold(
      appBar: AppBar(title: const Text('OPD Schedule')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          const Text('Walk-in consultation schedules for today and upcoming days.', style: TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 16),
          ...sessions.map((session) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: const IconCircle(icon: Icons.calendar_today_rounded, color: AppTheme.teal),
                title: Text(session.doctorName, style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(session.department, style: const TextStyle(color: AppTheme.navy, fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text('${session.days} · ${session.time}', style: const TextStyle(fontSize: 12)),
                  ],
                ),
                trailing: StatusPill(label: session.room, color: AppTheme.navy),
              ),
            ),
          )),
        ],
      ),
    );
  }
}

class VitalsPage extends StatelessWidget {
  const VitalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final vitals = controller.vitals;
    return Scaffold(
      appBar: AppBar(title: const Text('My Vitals')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          const Text('Tracking your health metrics over time.', style: TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.1,
            children: vitals.map((vital) => Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(vital.icon, color: AppTheme.teal, size: 24),
                    const Spacer(),
                    Text(vital.value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                    Text('${vital.unit} · ${vital.name}', style: const TextStyle(color: AppTheme.muted, fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            )).toList(),
          ),
          const SizedBox(height: 24),
          const Text('Recent Activity', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const IconCircle(icon: Icons.history_rounded, color: AppTheme.navy),
              title: const Text('Weekly Health Summary', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Your BP and Heart Rate have been stable this week.'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class LabReportsPage extends StatelessWidget {
  const LabReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final reports = controller.labReports;
    return Scaffold(
      appBar: AppBar(title: const Text('Lab reports')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          const Text(
            'Official test results from hospital pathology.',
            style: TextStyle(color: AppTheme.muted),
          ),
          const SizedBox(height: 16),
          ...reports.map(
            (report) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: const IconCircle(
                    icon: Icons.biotech_outlined,
                    color: AppTheme.teal,
                  ),
                  title: Text(
                    report.testName,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('${formatDateTime(report.date)} · ${report.id}'),
                  ),
                  trailing: StatusPill(
                    label: report.result,
                    color: report.status == 'Completed' ? AppTheme.success : AppTheme.warning,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PharmacyPage extends StatelessWidget {
  const PharmacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final items = controller.pharmacyItems;
    return Scaffold(
      appBar: AppBar(title: const Text('Pharmacy')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          const Text(
            'Medicine availability and pricing.',
            style: TextStyle(color: AppTheme.muted),
          ),
          const SizedBox(height: 16),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: const IconCircle(
                    icon: Icons.medication_outlined,
                    color: AppTheme.navy,
                  ),
                  title: Text(
                    item.name,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text('${item.type} · ${formatCurrency(item.price)}'),
                  trailing: StatusPill(
                    label: item.available ? 'In stock' : 'Out of stock',
                    color: item.available ? AppTheme.success : AppTheme.muted,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final appointments = controller.appointments;
    return Scaffold(
      appBar: AppBar(title: const Text('My tickets')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          const Text(
            'Digital entry tickets for your appointments.',
            style: TextStyle(color: AppTheme.muted),
          ),
          const SizedBox(height: 16),
          if (appointments.isEmpty)
             const Center(child: Text('No upcoming appointments.'))
          else
            ...appointments.map(
              (appointment) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _TicketCard(appointment: appointment),
              ),
            ),
        ],
      ),
    );
  }
}

class OffersPage extends StatelessWidget {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final offers = controller.offers;
    return Scaffold(
      appBar: AppBar(title: const Text('Exclusive Offers')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: offers.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final offer = offers[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatusPill(label: offer.discount, color: AppTheme.success),
                  const SizedBox(height: 12),
                  Text(offer.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(offer.description, style: const TextStyle(color: AppTheme.muted)),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AppTheme.canvas, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.teal.withValues(alpha: 0.2))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Code: ${offer.code}', style: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1)),
                        const Icon(Icons.copy_rounded, size: 18, color: AppTheme.teal),
                      ],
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

class VaccinesPage extends StatelessWidget {
  const VaccinesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final vaccines = controller.vaccines;
    return Scaffold(
      appBar: AppBar(title: const Text('Vaccination History')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: vaccines.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final v = vaccines[index];
          return Card(
            child: ListTile(
              leading: const IconCircle(icon: Icons.vaccines_rounded, color: AppTheme.navy),
              title: Text(v.name, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('Administered: ${formatDateTime(v.date).split(',').first}${v.nextDose != null ? '\nNext Dose: ${v.nextDose}' : ''}'),
              trailing: StatusPill(label: v.status, color: AppTheme.success),
            ),
          );
        },
      ),
    );
  }
}

class HealthRecordsPage extends StatelessWidget {
  const HealthRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final records = controller.healthRecords;
    return Scaffold(
      appBar: AppBar(title: const Text('Medical Records')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: records.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final r = records[index];
          return Card(
            child: ListTile(
              leading: const IconCircle(icon: Icons.history_edu_rounded, color: AppTheme.teal),
              title: Text(r.title, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('${r.type} · ${r.doctor}\n${formatDateTime(r.date).split(',').first}'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  const _TicketCard({required this.appointment});
  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.navy,
            child: Row(
              children: [
                const Icon(Icons.confirmation_number_outlined, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Entry Ticket',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                      Text(
                        appointment.id,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
                Text(
                  appointment.time,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appointment.doctorName,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                      Text(
                        appointment.department,
                        style: const TextStyle(color: AppTheme.muted),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined, size: 14, color: AppTheme.muted),
                          const SizedBox(width: 6),
                          Text(
                            formatDateTime(appointment.date).split(',').first,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.canvas, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Icon(Icons.qr_code_2_rounded, size: 60, color: AppTheme.ink),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
