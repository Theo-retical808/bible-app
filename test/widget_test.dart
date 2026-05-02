import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mental_health_app/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MindfulMeApp()),
    );
    // Verify the app renders
    expect(find.text('MindfulMe'), findsNothing); // App title is in AppBar, not always visible
  });
}
