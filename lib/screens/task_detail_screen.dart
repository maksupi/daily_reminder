import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../utils/format.dart';
import '../widgets/priority_chip.dart';

enum DetailAction { toggle, delete }

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail tugas')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  task.title,
                  style: text.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    decoration:
                        task.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: PriorityChip(priority: task.priority),
                ),
                const SizedBox(height: 20),
                _InfoRow(
                  icon: Icons.calendar_today_outlined,
                  label: formatDateLong(task.dueDate),
                ),
                const SizedBox(height: 8),
                _InfoRow(
                  icon: task.isDone
                      ? Icons.check_circle_outline
                      : Icons.radio_button_unchecked,
                  label: task.isDone ? 'Selesai' : 'Belum selesai',
                ),
                if (task.description.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(task.description, style: text.bodyLarge),
                  ),
                ],
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: () => Navigator.pop(context, DetailAction.toggle),
                  child: Text(
                    task.isDone ? 'Tandai belum selesai' : 'Tandai selesai',
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.pop(context, DetailAction.delete),
                  style: TextButton.styleFrom(foregroundColor: scheme.error),
                  child: const Text('Hapus tugas'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 20, color: scheme.onSurfaceVariant),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyLarge)),
      ],
    );
  }
}
