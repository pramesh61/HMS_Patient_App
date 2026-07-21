import 'package:flutter/material.dart';
import '../domain/hospital_controller.dart';
import '../domain/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class AppointmentDashboard extends StatefulWidget {
  const AppointmentDashboard({super.key});

  @override
  State<AppointmentDashboard> createState() => _AppointmentDashboardState();
}

class _AppointmentDashboardState extends State<AppointmentDashboard> {
  @override
  Widget build(BuildContext context) {
    final controller = HospitalScope.watch(context);
    final upcoming = controller.appointments;
    final history = controller.previousAppointments;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        const Text('Appointments', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1)),
        const Text('Manage your medical visits.', style: TextStyle(color: AppTheme.muted, fontSize: 16)),
        const SizedBox(height: 32),
        const Text('Upcoming Visits', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        if (upcoming.isEmpty)
          const Center(child: Padding(padding: EdgeInsets.all(32), child: Text('No upcoming visits.', style: TextStyle(color: AppTheme.muted))))
        else
          ...upcoming.map((a) => _AppointmentCard(appointment: a, controller: controller)),
        const SizedBox(height: 32),
        const Text('Past Records', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        ...history.map((a) => _AppointmentCard(appointment: a, controller: controller, isPast: true)),
      ],
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({required this.appointment, required this.controller, this.isPast = false});
  final Appointment appointment;
  final HospitalController controller;
  final bool isPast;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: isPast ? AppTheme.muted.withValues(alpha: 0.1) : AppTheme.navy.withValues(alpha: 0.1), borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
            child: Row(
              children: [
                Icon(Icons.assignment_ind_outlined, color: isPast ? AppTheme.muted : AppTheme.navy, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(appointment.doctorName, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                      Text(appointment.department, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
                    ],
                  ),
                ),
                StatusPill(label: appointment.status, color: _getStatusColor()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailRow('Date', formatDateTime(appointment.date).split(',').first),
                          const SizedBox(height: 4),
                          _buildDetailRow('Time', appointment.time),
                          const SizedBox(height: 4),
                          _buildDetailRow('Total', formatCurrency(appointment.totalAmount)),
                          const SizedBox(height: 4),
                          _buildDetailRow('Paid', formatCurrency(appointment.paidAmount), color: AppTheme.success),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(border: Border.all(color: AppTheme.canvas), borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.qr_code_2_rounded, size: 64),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 12),
                if (!isPast && appointment.status != 'Paid' && appointment.dueAmount > 0)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => controller.payAppointment(appointment.id),
                      style: ElevatedButton.styleFrom(backgroundColor: AppTheme.navy, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: Text('Pay Due: ${formatCurrency(appointment.dueAmount)}'),
                    ),
                  ),
                if (!isPast)
                  TextButton(
                    onPressed: () => _confirmCancel(context),
                    child: const Text('Cancel Appointment', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? color}) {
    return Row(
      children: [
        Text('$label: ', style: const TextStyle(color: AppTheme.muted, fontSize: 12, fontWeight: FontWeight.w600)),
        Text(value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: color)),
      ],
    );
  }

  Color _getStatusColor() {
    if (isPast) return AppTheme.muted;
    if (appointment.status == 'Paid') return AppTheme.success;
    return AppTheme.warning;
  }

  void _confirmCancel(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Visit'),
        content: const Text('Are you sure? This action cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('No')),
          ElevatedButton(onPressed: () { controller.cancelAppointment(appointment.id); Navigator.pop(ctx); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white), child: const Text('Cancel')),
        ],
      ),
    );
  }
}
