import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../utils/format.dart';
import 'task_card.dart';

/// Judul tanggal terpilih beserta daftar tugas pada tanggal itu.
/// Dipasang di dalam widget yang bisa di-scroll oleh induknya.
class DayTaskList extends StatelessWidget {
  const DayTaskList({
    super.key,
    required this.day,
    required this.tasks,
    required this.onToggle,
    required this.onOpen,
    required this.onAdd,
  });

  final DateTime day;
  final List<Task> tasks;
  final ValueChanged<Task> onToggle;
  final ValueChanged<Task> onOpen;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final isToday = isSameDay(day, DateTime.now());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(day: day, isToday: isToday, tasks: tasks),
        const SizedBox(height: 16),
        if (tasks.isEmpty)
          _EmptyState(isToday: isToday, onAdd: onAdd)
        else
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: ColoredBox(
              color: Colors.white,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: tasks.length,
                itemBuilder: (context, i) {
                  final task = tasks[i];
                  return TaskCard(
                    task: task,
                    onToggle: () => onToggle(task),
                    onTap: () => onOpen(task),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

/// Lencana tanggal, judul hari, dan kemajuan tugas.
class _Header extends StatelessWidget {
  const _Header({
    required this.day,
    required this.isToday,
    required this.tasks,
  });

  final DateTime day;
  final bool isToday;
  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final muted = scheme.onSurfaceVariant;
    final doneCount = tasks.where((t) => t.isDone).length;
    final badgeColor = Color.alphaBlend(scheme.primary.withAlpha(28), Colors.white);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: badgeColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${day.day}',
                      style: text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: scheme.primary,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      namaBulanPendek(day.month),
                      style: text.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: scheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isToday ? 'Hari ini' : namaHari(day),
                    style: text.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    isToday
                        ? '${namaHari(day)}, ${formatDateLong(day)}'
                        : formatDateLong(day),
                    style: text.bodyMedium?.copyWith(color: muted),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (tasks.isNotEmpty) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: doneCount / tasks.length,
                    minHeight: 6,
                    backgroundColor: badgeColor,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '$doneCount dari ${tasks.length} selesai',
                style: text.bodyMedium?.copyWith(color: muted),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Tampilan saat belum ada tugas, dengan ajakan menambah.
class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.isToday, required this.onAdd});

  final bool isToday;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Color.alphaBlend(scheme.primary.withAlpha(28), Colors.white),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.event_available_outlined,
              size: 30,
              color: scheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isToday ? 'Tidak ada tugas hari ini' : 'Tidak ada tugas di tanggal ini',
            textAlign: TextAlign.center,
            style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Tambahkan tugas supaya tidak terlewat.',
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          FilledButton.tonal(
            onPressed: onAdd,
            child: const Text('Tambah tugas'),
          ),
        ],
      ),
    );
  }
}
