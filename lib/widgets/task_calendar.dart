import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../utils/format.dart';

/// Kalender bulanan buatan sendiri. Tanggal yang punya tugas diberi titik.
/// Bulan yang sedang ditampilkan adalah state lokal widget ini; tanggal
/// terpilih dimiliki layar induk karena memengaruhi daftar tugas.
class TaskCalendar extends StatefulWidget {
  const TaskCalendar({
    super.key,
    required this.tasks,
    required this.selectedDay,
    required this.onDaySelected,
  });

  final List<Task> tasks;
  final DateTime selectedDay;
  final ValueChanged<DateTime> onDaySelected;

  @override
  State<TaskCalendar> createState() => _TaskCalendarState();
}

class _TaskCalendarState extends State<TaskCalendar> {
  static const _hari = ['Min', 'Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab'];

  late DateTime _month;

  @override
  void initState() {
    super.initState();
    _month = DateTime(widget.selectedDay.year, widget.selectedDay.month);
  }

  void _shiftMonth(int delta) {
    setState(() => _month = DateTime(_month.year, _month.month + delta));
  }

  void _goToToday() {
    final today = dateOnly(DateTime.now());
    setState(() => _month = DateTime(today.year, today.month));
    widget.onDaySelected(today);
  }

  Widget _buildDay(DateTime day, DateTime today, ColorScheme scheme) {
    final isSelected = isSameDay(day, widget.selectedDay);
    final isToday = isSameDay(day, today);
    final hasTask = widget.tasks.any((t) => isSameDay(t.dueDate, day));

    final Color textColor;
    if (isSelected) {
      textColor = scheme.onPrimary;
    } else if (isToday) {
      textColor = scheme.primary;
    } else {
      textColor = scheme.onSurface;
    }

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${day.day} ${namaBulan(day.month)}'
          '${hasTask ? ', ada tugas' : ''}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onDaySelected(day),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? scheme.primary : null,
                    border: (isToday && !isSelected)
                        ? Border.all(color: scheme.primary, width: 1.5)
                        : null,
                  ),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${day.day}',
                  style: TextStyle(
                    color: textColor,
                    fontWeight:
                        (isToday || isSelected) ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
              if (hasTask)
                Positioned(
                  bottom: 5,
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: isSelected ? scheme.onPrimary : scheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final today = DateTime.now();
    // Kolom pertama adalah Minggu: weekday Senin=1 ... Minggu=7.
    final offset = DateTime(_month.year, _month.month, 1).weekday % 7;
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 4,
            children: [
              Text(
                '${namaBulan(_month.month)} ${_month.year}',
                style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: _goToToday,
                    child: const Text('Hari ini'),
                  ),
                  IconButton(
                    onPressed: () => _shiftMonth(-1),
                    icon: const Icon(Icons.chevron_left),
                    tooltip: 'Bulan sebelumnya',
                  ),
                  IconButton(
                    onPressed: () => _shiftMonth(1),
                    icon: const Icon(Icons.chevron_right),
                    tooltip: 'Bulan berikutnya',
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final h in _hari)
                Expanded(
                  child: Center(
                    child: Text(
                      h,
                      style: text.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          GridView.count(
            crossAxisCount: 7,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (var i = 0; i < offset; i++) const SizedBox.shrink(),
              for (var d = 1; d <= daysInMonth; d++)
                _buildDay(DateTime(_month.year, _month.month, d), today, scheme),
            ],
          ),
        ],
      ),
    );
  }
}
