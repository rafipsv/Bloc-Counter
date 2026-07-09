import 'package:bloc_counter/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build the full app so the test covers routing, theme, and page wiring.
    await tester.pumpWidget(const MyApp());

    // The first rendered state should match the bloc's initial state.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tapping the increment button dispatches IncrementEvent to CounterBloc.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // The UI should rebuild with the next emitted state.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
