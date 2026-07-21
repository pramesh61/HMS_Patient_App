import 'package:flutter_test/flutter_test.dart';
import 'package:hms_mobile/main.dart';

void main() {
  testWidgets('starts on the staff sign-in screen', (tester) async {
    await tester.pumpWidget(const HospitalMobileApp());

    expect(find.text('Sign in to reception'), findsOneWidget);
    expect(find.text('Bishnu Tara'), findsOneWidget);
  });
}
