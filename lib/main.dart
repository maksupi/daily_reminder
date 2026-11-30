import 'package:material_ui/material_ui.dart';

import 'data/task_repository.dart';
import 'data/task_storage.dart';
import 'screens/task_list_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(DailyReminderApp(repository: TaskRepository(TaskStorage())));
}

class DailyReminderApp extends StatelessWidget {
  const DailyReminderApp({super.key, required this.repository});

  final TaskRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Reminder',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: TaskListScreen(repository: repository),
    );
  }
}
