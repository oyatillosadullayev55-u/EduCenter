import 'package:educenter/models/app_models.dart';
import 'package:educenter/services/app_state.dart';
import 'package:educenter/services/billing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Invalid input never becomes a zero payment', () {
    for (final input in ['', '-1', 'NaN', 'Infinity', '12.345', '101', '1e2']) {
      expect(parsePayment(input, 100), isNull);
    }
    expect(parsePayment('0', 100), 0);
    expect(parsePayment(' 99,50 ', 100), 99.5);
    expect(parsePayment('100', 100), 100);
  });

  test('New year preserves December and rejects stale edits', () async {
    SharedPreferences.setMockInitialValues({});
    var now = DateTime(2026, 12, 31);
    final app = AppState(clock: () => now);
    await app.ready;
    final group = app.groups.first;
    app.addUser('Ali', 'a@example.org', 'demo', UserRole.student, groupId: group.id);
    final id = app.users.last.id;
    expect(app.updatePayment(id, group.id, '2026-12', 200), isTrue);
    now = DateTime(2027, 1);
    expect(app.currentMonth, '2027-01');
    expect(app.updatePayment(id, group.id, '2026-12', 0), isFalse);
    expect(app.updatePayment(id, group.id, app.currentMonth, double.nan), isFalse);
    expect(app.updatePayment(id, 'missing', app.currentMonth, 100), isFalse);
    expect(app.updatePayment(id, group.id, app.currentMonth, 100), isTrue);
    expect(app.updatePayment(id, group.id, app.currentMonth, 150), isTrue);
    expect(app.paymentRecords.map((r) => r.paidAmount), [200, 150]);
  });

  test('Missing groups do not erase saved payments on startup', () async {
    const data = '[{"studentId":"s","groupId":"g","month":"2025-03","totalAmount":100,"paidAmount":60}]';
    SharedPreferences.setMockInitialValues({'educenter_payments': data});
    final app = AppState();
    await app.ready;
    expect(app.paymentRecords.single.paidAmount, 60);
    expect((await SharedPreferences.getInstance()).getString('educenter_payments'), data);
  });
}
