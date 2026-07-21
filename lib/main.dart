import 'package:flutter/material.dart';

import 'domain/hospital_controller.dart';
import 'screens/home_shell.dart';
import 'screens/sign_in_page.dart';
import 'theme/app_theme.dart';
import 'widgets/app_widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HospitalMobileApp());
}

class HospitalMobileApp extends StatefulWidget {
  const HospitalMobileApp({super.key});

  @override
  State<HospitalMobileApp> createState() => _HospitalMobileAppState();
}

class _HospitalMobileAppState extends State<HospitalMobileApp> {
  late final HospitalController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HospitalController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, child) {
        return HospitalScope(
          controller: _controller,
          child: MaterialApp(
            title: 'Bishnu Tara HMS',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            home: _controller.isSignedIn ? const HomeShell() : const SignInPage(),
          ),
        );
      },
    );
  }
}
