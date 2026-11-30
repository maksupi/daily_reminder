import 'package:material_ui/material_ui.dart';

import '../data/task_repository.dart';
import '../models/task.dart';
import '../utils/format.dart';
import '../widgets/day_task_list.dart';
import '../widgets/task_calendar.dart';
import 'task_detail_screen.dart';
import 'task_form_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key, required this.repository});

  final TaskRepository repository;

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  // Satu-satunya state milik layar ini: tanggal yang sedang dipilih.
  DateTime _selectedDay = dateOnly(DateTime.now());
  final _calendarKey = GlobalKey();

  TaskRepository get _repo => widget.repository;

  @override
  void initState() {
    super.initState();
    _repo.load();
  }

  Future<void> _openForm() async {
    final newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (_) => TaskFormScreen(initialDate: _selectedDay),
      ),
    );
    if (newTask != null) _repo.add(newTask);
  }

  Future<void> _openDetail(Task task) async {
    final action = await Navigator.push<DetailAction>(
      context,
      MaterialPageRoute(builder: (_) => TaskDetailScreen(task: task)),
    );
    if (action == DetailAction.toggle) {
      _repo.toggle(task);
    } else if (action == DetailAction.delete) {
      _repo.remove(task);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Reminder')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openForm,
        icon: const Icon(Icons.add),
        label: const Text('Tambah tugas'),
      ),
      body: ListenableBuilder(
        listenable: _repo,
        builder: (context, _) {
          if (_repo.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final calendar = TaskCalendar(
            key: _calendarKey,
            tasks: _repo.tasks,
            selectedDay: _selectedDay,
            onDaySelected: (day) => setState(() => _selectedDay = day),
          );
          final dayList = DayTaskList(
            day: _selectedDay,
            tasks: _repo.tasksOn(_selectedDay),
            onToggle: _repo.toggle,
            onOpen: _openDetail,
            onAdd: _openForm,
          );

          return LayoutBuilder(
            builder: (context, constraints) {
              // Jendela lebar (tablet, ponsel landscape): dua kolom.
              if (constraints.maxWidth >= 720) {
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 400,
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(16, 8, 8, 96),
                            child: calendar,
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(8, 8, 16, 96),
                            child: dayList,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              // Layar sempit: satu kolom.
              return Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        calendar,
                        const SizedBox(height: 20),
                        dayList,
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
