import 'package:flutter_test/flutter_test.dart';

import 'package:e_commerce/main.dart';

void main() {
  testWidgets('Auth screen shows login and register options', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
