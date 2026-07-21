import 'package:flutter/material.dart';
import '../domain/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key, required this.doctor});
  final Doctor doctor;

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _idNumber = TextEditingController();
  final _paidAmount = TextEditingController(text: '3000');
  String _gender = 'Male';
  String _idType = 'Citizenship';
  String _paymentMethod = 'Fonepay';
  final double _totalAmount = 3000.0;

  @override
  void dispose() {
    _idNumber.dispose();
    _paidAmount.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final controller = HospitalScope.read(context);
    controller.bookAppointment(
      doctor: widget.doctor,
      date: DateTime.now().add(const Duration(days: 1)),
      time: '10:00 AM',
      gender: _gender,
      idType: _idType,
      idNumber: _idNumber.text.trim(),
      paymentMethod: _paymentMethod,
      totalAmount: _totalAmount,
      paidAmount: double.tryParse(_paidAmount.text) ?? 0.0,
    );
    Navigator.pop(context);
    controller.setTabIndex(3);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Appointment registered successfully!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Appointment Registration')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Booking with ${widget.doctor.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 24),
            const Text('Patient Details', style: TextStyle(color: AppTheme.teal, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _gender,
              decoration: const InputDecoration(labelText: 'Gender'),
              items: ['Male', 'Female', 'Other'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => _gender = v!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _idType,
              decoration: const InputDecoration(labelText: 'ID Type'),
              items: ['Citizenship', 'Passport', 'National ID', 'Driving License'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => _idType = v!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _idNumber,
              decoration: const InputDecoration(labelText: 'ID Number'),
              validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 32),
            const Text('Payment Details', style: TextStyle(color: AppTheme.teal, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _paymentMethod,
              decoration: const InputDecoration(labelText: 'Payment Method'),
              items: ['Fonepay', 'Card', 'Cash', 'eSewa', 'Bank Transfer'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => _paymentMethod = v!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: formatCurrency(_totalAmount),
              enabled: false,
              decoration: const InputDecoration(labelText: 'Total Amount'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _paidAmount,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Paying Amount'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            _FinancialSummary(total: _totalAmount, paid: double.tryParse(_paidAmount.text) ?? 0.0),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.navy, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text('Confirm Registration & Generate Bill', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    );
  }
}

class _FinancialSummary extends StatelessWidget {
  const _FinancialSummary({required this.total, required this.paid});
  final double total;
  final double paid;
  @override
  Widget build(BuildContext context) {
    final due = total > paid ? total - paid : 0.0;
    final ret = paid > total ? paid - total : 0.0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.canvas, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.teal.withValues(alpha: 0.1))),
      child: Column(
        children: [
          _buildSummaryRow('Due Amount', formatCurrency(due), color: due > 0 ? Colors.red : null),
          const SizedBox(height: 8),
          _buildSummaryRow('Return Amount', formatCurrency(ret), color: ret > 0 ? AppTheme.success : null),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        Text(value, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: color)),
      ],
    );
  }
}
