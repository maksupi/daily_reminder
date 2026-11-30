import 'package:daily_reminder/data/task_repository.dart';
import 'package:daily_reminder/data/task_storage.dart';
import 'package:daily_reminder/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('menampilkan beranda', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      DailyReminderApp(repository: TaskRepository(TaskStorage())),
    );
    await tester.pumpAndSettle();
    expect(find.text('Daily Reminder'), findsOneWidget);
  });
}
