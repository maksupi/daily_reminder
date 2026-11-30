import 'package:flutter/foundation.dart';

import '../models/task.dart';
import '../utils/format.dart';
import 'sample_tasks.dart';
import 'task_storage.dart';

/// Pemegang daftar tugas. Layar hanya membaca dan memanggil method di sini;
/// penyimpanan permanen juga diurus di sini, bukan di widget.
class TaskRepository extends ChangeNotifier {
  TaskRepository(this._storage);

  final TaskStorage _storage;
  List<Task> _tasks = [];
  bool _loading = true;

  bool get isLoading => _loading;
  List<Task> get tasks => List.unmodifiable(_tasks);

  /// Membaca data tersimpan; pada pemakaian pertama memakai data contoh.
  Future<void> load() async {
    final saved = await _storage.load();
    _tasks = saved ?? buildSampleTasks();
    _loading = false;
    notifyListeners();
  }

  /// Tugas pada satu tanggal; yang belum selesai ditampilkan lebih dulu.
  List<Task> tasksOn(DateTime day) {
    final onDay = _tasks.where((t) => isSameDay(t.dueDate, day));
    return [
      ...onDay.where((t) => !t.isDone),
      ...onDay.where((t) => t.isDone),
    ];
  }

  void add(Task task) {
    _tasks.add(task);
    _commit();
  }

  void toggle(Task task) {
    task.isDone = !task.isDone;
    _commit();
  }

  void remove(Task task) {
    _tasks.remove(task);
    _commit();
  }

  void _commit() {
    notifyListeners();
    _storage.save(_tasks);
  }
}
