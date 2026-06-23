// Widget tests for the JAA Rentals luxury car-rental app.

import 'package:flutter_test/flutter_test.dart';

import 'package:jaa_rentals/main.dart';

void main() {
  group('JAA Rentals', () {
    testWidgets('welcome screen renders the headline and CTA', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.text('Premium cars.\nEnjoy the luxury'), findsOneWidget);
      expect(find.text("Let's Get Started"), findsOneWidget);
    });

    testWidgets('navigates from welcome to the car feed', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text("Let's Get Started"));
      await tester.pumpAndSettle();

      expect(find.text('Fortuner GR'), findsOneWidget);
    });
  });
}
