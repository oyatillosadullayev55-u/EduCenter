import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:educenter/main.dart';

void main() {
  testWidgets('EduCenter app loads login screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const EduCenterApp());
    await tester.pumpAndSettle();

    // Verify login screen title is present.
    expect(find.text('O\'quv Markazi CRM'), findsOneWidget);
  });
}
