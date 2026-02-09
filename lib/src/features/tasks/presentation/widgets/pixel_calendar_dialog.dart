import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../data/local/app_database.dart';
import '../providers/task_providers.dart';
import '../../../stats/presentation/providers/stats_providers.dart';

final monthlyStatsProvider = StreamProvider.family<Map<DateTime, double>, DateTime>((ref, month) {
  // Get tasks and entries
  final start = DateTime(month.year, month.month, 1);
  final end = DateTime(month.year, month.month + 1, 1);

  final tasksRepo = ref.watch(taskRepositoryProvider);
  final paramsRepo = ref.watch(parametersRepositoryProvider);

  // We need streams for both
  return tasksRepo.watchEntriesForRange(start, end).combineLatest2(
    paramsRepo.watchAllEntriesForRange(start, end), (
      List<TaskEntry> taskEntries, 
      List<ParameterEntry> paramEntries
    ) {
      final Map<DateTime, double> stats = {};
      
      // Aggregate by day
      // 1. Task entries count as `count`
      for (final entry in taskEntries) {
        final date = DateTime(entry.date.year, entry.date.month, entry.date.day);
        stats[date] = (stats[date] ?? 0) + entry.count;
      }

      // 2. Param entries count as 1 if not empty
      for (final entry in paramEntries) {
        if (entry.value.isNotEmpty) {
           final date = DateTime(entry.date.year, entry.date.month, entry.date.day);
           stats[date] = (stats[date] ?? 0) + 1;
        }
      }
      
      // Ideally normalize this (e.g., divide by total targets)
      // Since total targets can fluctuate daily and we don't track history of targets,
      // we'll just use raw counts for visualized "heat". 
      // User can see relative activity.
      // To scale opacity 0.0 - 1.0, we need a max value.
      // Let's assume a "good day" is maybe 5-10 completions.
      // Or we can find the max in this month and scale relative to that.
      
      return stats;
    }
  );
});

// Extension for combineLatest2 since rxdart might not be in
extension StreamCombineLatest<T> on Stream<T> {
  Stream<R> combineLatest2<S, R>(Stream<S> other, R Function(T, S) combiner) async* {
    final stream1 = this;
    final stream2 = other;
    
    // Simple implementation for CombineLatest behavior
    // This is tricky without rxdart, let's use a simpler approach.
    // Actually we can just await both futures in a provider if we weren't using streams.
    // For streams, we really should use StreamGroup or rxdart.
    // Given we don't have rxdart in pubspec, let's just make the provider ref.watch both streams individually
    // But ref.watch(stream) returns AsyncValue.
    // So the provider logic above needs to be inside the build body where we watch both.
    // Let's change the pattern.
  }
}

class PixelCalendarDialog extends ConsumerStatefulWidget {
  final DateTime initialDate;

  const PixelCalendarDialog({super.key, required this.initialDate});

  @override
  ConsumerState<PixelCalendarDialog> createState() => _PixelCalendarDialogState();
}

class _PixelCalendarDialogState extends ConsumerState<PixelCalendarDialog> {
  late DateTime _currentMonth;

  @override
  void initState() {
    super.initState();
    _currentMonth = DateTime(widget.initialDate.year, widget.initialDate.month);
  }

  void _changeMonth(int offset) {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + offset);
    });
  }

  @override
  Widget build(BuildContext context) {
    // 1. Fetch Data Range
    final start = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final end = DateTime(_currentMonth.year, _currentMonth.month + 1, 0); // Last day

    final taskEntriesAsync = ref.watch(taskEntriesRangeProvider((start, end)));
    final paramEntriesAsync = ref.watch(paramEntriesRangeProvider((start, end)));

    return Dialog(
      backgroundColor: Colors.black,
      shape: const BeveledRectangleBorder(
        side: BorderSide(color: Color(0xFF00FF00), width: 2)
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Color(0xFF00FF00)),
                  onPressed: () => _changeMonth(-1),
                ),
                Text(
                  DateFormat.yMMMM().format(_currentMonth),
                  style: const TextStyle(
                    fontFamily: 'Jersey10', 
                    fontSize: 24,
                    color: Colors.white
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward, color: Color(0xFF00FF00)),
                  onPressed: () => _changeMonth(1),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Grid
            taskEntriesAsync.when(
              data: (taskEntries) => paramEntriesAsync.when(
                data: (paramEntries) {
                   return _buildCalendarGrid(context, taskEntries, paramEntries);
                },
                loading: () => const CircularProgressIndicator(),
                error: (e,s) => Text('Error: $e'),
              ),
              loading: () => const CircularProgressIndicator(),
               error: (e,s) => Text('Error: $e'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarGrid(BuildContext context, List<TaskEntry> taskEntries, List<ParameterEntry> paramEntries) {
    // Calculate stats
    final Map<int, int> dayCounts = {};
    int maxCount = 1; // Avoid divide by zero

    for (var e in taskEntries) {
      if (e.date.month == _currentMonth.month) {
        dayCounts[e.date.day] = (dayCounts[e.date.day] ?? 0) + e.count;
      }
    }
    for (var e in paramEntries) {
       if (e.value.isNotEmpty && e.date.month == _currentMonth.month) {
         dayCounts[e.date.day] = (dayCounts[e.date.day] ?? 0) + 1;
       }
    }

    if (dayCounts.isNotEmpty) {
      maxCount = dayCounts.values.reduce((curr, next) => curr > next ? curr : next);
      if (maxCount < 5) maxCount = 5; // Minimum scale
    }

    // Determine days
    final daysInMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final firstWeekday = DateTime(_currentMonth.year, _currentMonth.month, 1).weekday;
    
    // Grid Setup
    // Mon=1 ... Sun=7. If 1st is Fri(5), we need 4 empty slots (Mon,Tue,Wed,Thu)
    // Adjust logic if starting Sunday (usually 7%7=0)
    final emptySlots = firstWeekday - 1; 

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemCount: daysInMonth + emptySlots,
      itemBuilder: (context, index) {
        if (index < emptySlots) {
          return const SizedBox();
        }
        
        final day = index - emptySlots + 1;
        final count = dayCounts[day] ?? 0;
        final opacity = (count / maxCount).clamp(0.1, 1.0);
        final isToday = day == DateTime.now().day && 
                        _currentMonth.month == DateTime.now().month &&
                        _currentMonth.year == DateTime.now().year;

        return GestureDetector(
          onTap: () {
            ref.read(selectedDateProvider.notifier).state = DateTime(_currentMonth.year, _currentMonth.month, day);
            Navigator.pop(context);
          },
          child: Container(
            decoration: BoxDecoration(
              color: count > 0 
                ? const Color(0xFF00FF00).withOpacity(opacity)
                : Colors.transparent,
              border: Border.all(
                color: isToday ? Colors.white : Colors.grey[800]!,
                width: isToday ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(2), // Slight rounding or 0 for pure pixel
            ),
            alignment: Alignment.center,
            child: Text(
              '$day',
              style: TextStyle(
                color: count > 0 && opacity > 0.5 ? Colors.black : Colors.white70,
                fontSize: 12,
              ),
            ),
          ),
        );
      },
    );
  }
}

// Helpers for range providers
final taskEntriesRangeProvider = StreamProvider.family<List<TaskEntry>, (DateTime, DateTime)>((ref, range) {
  final (start, end) = range;
  // Make sure to include the end date fully (e.g. to next month 1st)
  // Our repo expects [start, end)
  final actualEnd = end.add(const Duration(days: 1)); 
  return ref.watch(taskRepositoryProvider).watchEntriesForRange(start, actualEnd);
});

final paramEntriesRangeProvider = StreamProvider.family<List<ParameterEntry>, (DateTime, DateTime)>((ref, range) {
  final (start, end) = range;
  final actualEnd = end.add(const Duration(days: 1));
  return ref.watch(parametersRepositoryProvider).watchAllEntriesForRange(start, actualEnd);
});
