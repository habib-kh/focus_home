import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:focus_home/app.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: FocusHomeApp(),
      ),
    );

    // Verify the app shows the Focus tab
    expect(find.text('Focus'), findsOneWidget);
  });
}
