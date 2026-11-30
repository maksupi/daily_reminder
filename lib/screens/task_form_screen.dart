import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../utils/format.dart';

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key, required this.initialDate});

  /// Tanggal awal tenggat (tanggal yang sedang dipilih di kalender).
  final DateTime initialDate;

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _dateController = TextEditingController();
  late DateTime _dueDate;
  Priority _priority = Priority.sedang;

  @override
  void initState() {
    super.initState();
    _dueDate = widget.initialDate;
    _dateController.text = formatDate(_dueDate);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035, 12, 31),
    );
    if (picked != null) {
      setState(() {
        _dueDate = picked;
        _dateController.text = formatDate(picked);
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final task = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      dueDate: _dueDate,
      priority: _priority,
    );
    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tugas baru')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                TextFormField(
                  controller: _titleController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(labelText: 'Judul tugas'),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Isi judul tugas dulu'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descController,
                  maxLines: 3,
                  decoration:
                      const InputDecoration(labelText: 'Deskripsi (opsional)'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _dateController,
                  readOnly: true,
                  onTap: _pickDate,
                  decoration: const InputDecoration(
                    labelText: 'Tenggat',
                    suffixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  validator: (v) => (v == null || v.isEmpty)
                      ? 'Pilih tanggal tenggat'
                      : null,
                ),
                const SizedBox(height: 24),
                Text('Level tugas', style: text.titleSmall),
                const SizedBox(height: 8),
                SegmentedButton<Priority>(
                  segments: [
                    for (final p in Priority.values)
                      ButtonSegment(value: p, label: Text(p.label)),
                  ],
                  selected: {_priority},
                  onSelectionChanged: (s) =>
                      setState(() => _priority = s.first),
                ),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: _submit,
                  child: const Text('Tambah tugas'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
