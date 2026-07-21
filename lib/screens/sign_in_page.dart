import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController(text: '9800000000');
  final _otp = TextEditingController();
  bool _otpSent = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _phone.dispose();
    _otp.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isLoading = false;
      _otpSent = true;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('OTP sent to your phone number.')),
      );
    }
  }

  void _signIn() {
    if (_otp.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid 6-digit OTP.')),
      );
      return;
    }
    HospitalScope.read(context).signIn();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 28),
                  Center(
                    child: Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: AppTheme.navy,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.local_hospital_rounded, color: Colors.white, size: 36),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Bishnu Tara',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800, letterSpacing: -.7),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Your personal health companion.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.muted),
                  ),
                  const SizedBox(height: 42),
                  Text(
                    _otpSent ? 'Verify identity' : 'Patient Registration',
                    style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _otpSent ? 'Enter the code sent to your mobile.' : 'Sign in with your phone to access records.',
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                  const SizedBox(height: 24),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        if (!_otpSent)
                          TextFormField(
                            controller: _phone,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: 'Phone number',
                              prefixIcon: Icon(Icons.phone_android_rounded),
                              hintText: '98XXXXXXXX',
                            ),
                            validator: (value) => (value == null || value.length < 10) ? 'Enter a valid phone number.' : null,
                            onFieldSubmitted: (_) => _sendOtp(),
                          )
                        else
                          TextFormField(
                            controller: _otp,
                            keyboardType: TextInputType.number,
                            autofocus: true,
                            decoration: const InputDecoration(
                              labelText: '6-digit OTP',
                              prefixIcon: Icon(Icons.lock_person_outlined),
                              hintText: '123456',
                            ),
                            onFieldSubmitted: (_) => _signIn(),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_isLoading)
                    const Center(child: CircularProgressIndicator())
                  else
                    ElevatedButton.icon(
                      onPressed: _otpSent ? _signIn : _sendOtp,
                      icon: Icon(_otpSent ? Icons.check_rounded : Icons.send_rounded),
                      label: Text(_otpSent ? 'Verify and Sign in' : 'Send OTP'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.navy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  if (_otpSent) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => setState(() => _otpSent = false),
                      child: const Text('Change phone number'),
                    ),
                  ],
                  const SizedBox(height: 48),
                  const Text('v2.0.0 · Patient Portal', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
