import 'package:flutter_test/flutter_test.dart';

import 'package:sender_api/app.dart';

/// Verifies that the phase 1 sender screen renders the main workflow.
void main() {
  testWidgets('renders sender screen and primary action', (WidgetTester tester) async {
    await tester.pumpWidget(const SenderApp());
    await tester.pumpAndSettle();

    expect(find.text('Sender API'), findsOneWidget);
    expect(find.text('Enviar evento'), findsAtLeastNWidgets(1));
    expect(find.text('event_type'), findsOneWidget);
    expect(find.text('message'), findsOneWidget);
    expect(find.text('alarm_type'), findsOneWidget);
  });
}
