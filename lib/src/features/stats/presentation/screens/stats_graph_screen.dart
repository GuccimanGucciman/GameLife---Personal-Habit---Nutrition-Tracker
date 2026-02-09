import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../data/local/app_database.dart';
import '../providers/graph_providers.dart';
import '../providers/stats_providers.dart' hide allParameterEntriesProvider;

enum GraphMode {
  combined,
  split,
}

class StatsGraphScreen extends ConsumerStatefulWidget {
  const StatsGraphScreen({super.key});

  @override
  ConsumerState<StatsGraphScreen> createState() => _StatsGraphScreenState();
}

class _StatsGraphScreenState extends ConsumerState<StatsGraphScreen> {
  GraphMode _selectedMode = GraphMode.combined;

  // --- New fields for time period selection ---
  final List<String> _periodOptions = [
    'All',
    '3 Months',
    '1 Month',
    '1 Week',
  ];
  String _selectedPeriod = 'All';
  DateTime? _firstAvailableDate; // TODO: Replace with actual fetch
  late DateTime _startDate;
  late DateTime _endDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    // TODO: Replace with actual logic to fetch first available data date
    _firstAvailableDate = DateTime.now().subtract(const Duration(days: 120));
    _setDefaultRange();
  }

  void _setDefaultRange() {
    final threeMonthsAgo = _endDate.subtract(const Duration(days: 90));
    if (_firstAvailableDate != null) {
      _startDate = _firstAvailableDate!.isAfter(threeMonthsAgo)
          ? _firstAvailableDate!
          : threeMonthsAgo;
    } else {
      _startDate = threeMonthsAgo;
    }
  }

  void _onPeriodChanged(String? value) {
    if (value == null) return;
    setState(() {
      _selectedPeriod = value;
      switch (value) {
        case 'All':
          _setDefaultRange();
          break;
        case '3 Months':
          _startDate = _endDate.subtract(const Duration(days: 90));
          break;
        case '1 Month':
          _startDate = _endDate.subtract(const Duration(days: 30));
          break;
        case '1 Week':
          _startDate = _endDate.subtract(const Duration(days: 7));
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final paramsAsync = ref.watch(parametersStreamProvider);
    final entriesAsync = ref.watch(parameterEntriesInRangeProvider((start: _startDate, end: _endDate)));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics', style: TextStyle(fontFamily: 'Jersey10', fontSize: 24)),
        actions: [
          IconButton(
            icon: const Icon(Icons.manage_search),
            tooltip: 'Manage Entries',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EntriesManagementScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Controls
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Graph Mode:', style: TextStyle(fontSize: 16)),
                DropdownButton<GraphMode>(
                  value: _selectedMode,
                  dropdownColor: const Color(0xFF222222),
                  items: const [
                    DropdownMenuItem(
                      value: GraphMode.combined,
                      child: Text('Combined Graph'),
                    ),
                    DropdownMenuItem(
                      value: GraphMode.split,
                      child: Text('Split Graphs'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedMode = value);
                    }
                  },
                ),
                // --- New: Time period dropdown ---
                const SizedBox(width: 16),
                const Text('Period:', style: TextStyle(fontSize: 16)),
                DropdownButton<String>(
                  value: _selectedPeriod,
                  items: _periodOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: _onPeriodChanged,
                ),
                const SizedBox(width: 16),
                Text('From: ${DateFormat.yMd().format(_startDate)}'),
                const SizedBox(width: 8),
                Text('To: ${DateFormat.yMd().format(_endDate)}'),
              ],
            ),
            const SizedBox(height: 16),
            // Content
            Expanded(
              child: paramsAsync.when(
                data: (params) {
                  final numericParams = params.where((p) => p.type == 0 || p.type == 2).toList();
                  if (numericParams.isEmpty) {
                    return const Center(child: Text('No numeric parameters to track.'));
                  }
                  return entriesAsync.when(
                    data: (entries) {
                      if (entries.isEmpty) {
                        return const Center(child: Text('No data recorded for this period.'));
                      }
                      if (_selectedMode == GraphMode.combined) {
                        return _buildCombinedGraph(numericParams, entries, _startDate, _endDate);
                      } else {
                        return _buildSplitGraphs(numericParams, entries, _startDate, _endDate);
                      }
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, s) => Center(child: Text('Error loading entries: $e')),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, s) => Center(child: Text('Error loading parameters: $e')),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCombinedGraph(
    List<TrackedParameter> params, 
    List<ParameterEntry> entries,
    DateTime startDate,
    DateTime endDate,
  ) {
    // Collect LineBars
    final lines = <LineChartBarData>[];
    double minY = double.infinity;
    double maxY = double.negativeInfinity;

    for (final param in params) {
      final paramEntries = entries.where((e) => e.parameterId == param.id).toList();
      // Sort by date
      paramEntries.sort((a, b) => a.date.compareTo(b.date));

      final spots = <FlSpot>[];
      for (final entry in paramEntries) {
        // Fix: support both comma and period as decimal separator
        final valueStr = entry.value.replaceAll(',', '.');
        final double? value = double.tryParse(valueStr);
        print('value for param ${param.name} on ${entry.date}: ${entry.value} parsed as $value');
        if (value != null) {
          // X is milliseconds since epoch for precise positioning
          spots.add(FlSpot(entry.date.millisecondsSinceEpoch.toDouble(), value));
          if (value < minY) minY = value;
          if (value > maxY) maxY = value;
        }
      }

      if (spots.isNotEmpty) {
        lines.add(
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: Color(param.color),
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: false),
          ),
        );
      }
    }

    if (lines.isEmpty) {
      return const Center(child: Text('No numeric data found.'));
    }

    // Add padding to Y range
    if (minY == double.infinity) minY = 0;
    if (maxY == double.negativeInfinity) maxY = 10;
    if (minY == maxY) {
      minY -= 1;
      maxY += 1;
    }
    final double yRange = maxY - minY;
    minY -= yRange * 0.1;
    maxY += yRange * 0.1;

    return Column(
      children: [
        // Legend
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: lines.map((line) {
             final param = params.firstWhere((p) => Color(p.color).value == line.color?.value);
             return Row(
               mainAxisSize: MainAxisSize.min,
               children: [
                 Container(width: 12, height: 12, color: line.color),
                 const SizedBox(width: 4),
                 Text(param.name, style: const TextStyle(fontSize: 12)),
               ],
             );
          }).toList(),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: LineChart(
            LineChartData(
              lineBarsData: lines,
              minY: minY,
              maxY: maxY,
              minX: startDate.millisecondsSinceEpoch.toDouble(),
              maxX: endDate.millisecondsSinceEpoch.toDouble(),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          DateFormat('M/d').format(date),
                          style: const TextStyle(fontSize: 10, color: Colors.white54),
                        ),
                      );
                    },
                    interval: _calculateInterval(startDate, endDate), 
                  ),
                ),
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: true, reservedSize: 40),
                ),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: true,
                getDrawingHorizontalLine: (value) => const FlLine(color: Colors.white10, strokeWidth: 1),
                getDrawingVerticalLine: (value) => const FlLine(color: Colors.white10, strokeWidth: 1),
              ),
              borderData: FlBorderData(
                show: true,
                border: Border.all(color: Colors.white24),
              ),
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipItems: (touchedSpots) {
                    return touchedSpots.map((spot) {
                      // Find param name by color matching (heuristic)
                      final paramName = params.firstWhere(
                        (p) => Color(p.color).value == spot.bar.color?.value,
                        orElse: () => const TrackedParameter(id: -1, name: 'Unknown', type: 0, color: 0),
                      ).name;
                      final date = DateTime.fromMillisecondsSinceEpoch(spot.x.toInt());
                      return LineTooltipItem(
                        '$paramName\n${DateFormat('MMM d').format(date)}: ${spot.y.toStringAsFixed(1)}',
                        const TextStyle(color: Colors.white),
                      );
                    }).toList();
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSplitGraphs(
    List<TrackedParameter> params, 
    List<ParameterEntry> entries,
    DateTime startDate,
    DateTime endDate,
  ) {
    return ListView.builder(
      itemCount: params.length,
      itemBuilder: (context, index) {
        final param = params[index];
        final paramEntries = entries.where((e) => e.parameterId == param.id).toList();
        
        // Skip empty params if desired, or show empty graph
        if (paramEntries.isEmpty) return const SizedBox.shrink();

        paramEntries.sort((a, b) => a.date.compareTo(b.date));

        final spots = <FlSpot>[];
        double minY = double.infinity;
        double maxY = double.negativeInfinity;

        for (final entry in paramEntries) {
          final valueStr = entry.value.replaceAll(',', '.');
          final double? value = double.tryParse(valueStr);
          if (value != null) {
            spots.add(FlSpot(entry.date.millisecondsSinceEpoch.toDouble(), value));
            if (value < minY) minY = value;
            if (value > maxY) maxY = value;
          }
        }

        if (spots.isEmpty) return const SizedBox.shrink();
        
        // Add padding
        if (minY == double.infinity) minY = 0;
        if (maxY == double.negativeInfinity) maxY = 10;
        if (minY == maxY) {
             minY -= 1;
             maxY += 1;
        }
        final double yRange = maxY - minY;
        minY -= yRange * 0.1;
        maxY += yRange * 0.1;


        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(param.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                SizedBox(
                  height: 150,
                  child: LineChart(
                    LineChartData(
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: Color(param.color),
                          barWidth: 3,
                          isStrokeCapRound: true,
                          dotData: const FlDotData(show: true),
                          belowBarData: BarAreaData(
                            show: true,
                            color: Color(param.color).withOpacity(0.1),
                          ),
                        ),
                      ],
                      minY: minY,
                      maxY: maxY,
                      minX: startDate.millisecondsSinceEpoch.toDouble(),
                      maxX: endDate.millisecondsSinceEpoch.toDouble(),
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                               final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
                               return Padding(
                                 padding: const EdgeInsets.only(top: 8.0),
                                 child: Text(
                                   DateFormat('MM/dd').format(date),
                                   style: const TextStyle(fontSize: 10, color: Colors.white54),
                                 ),
                               );
                            },
                            interval: _calculateInterval(startDate, endDate),
                          ),
                        ),
                        leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: true, reservedSize: 30),
                        ),
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: true,
                        getDrawingHorizontalLine: (value) => const FlLine(color: Colors.white10, strokeWidth: 1),
                        getDrawingVerticalLine: (value) => const FlLine(color: Colors.white10, strokeWidth: 1),
                      ),
                      borderData: FlBorderData(show: true, border: Border.all(color: Colors.white24)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Optimize interval based on duration
  double _calculateInterval(DateTime start, DateTime end) {
    final duration = end.difference(start);
    if (duration.inDays > 100) {
      return Duration(days: 30).inMilliseconds.toDouble(); // Monthly
    } else if (duration.inDays > 30) {
      return Duration(days: 7).inMilliseconds.toDouble(); // Weekly
    } else {
      return Duration(days: 1).inMilliseconds.toDouble(); // Daily
    }
  }
}

// ============ ENTRIES MANAGEMENT SCREEN ============

class EntriesManagementScreen extends ConsumerStatefulWidget {
  const EntriesManagementScreen({super.key});

  @override
  ConsumerState<EntriesManagementScreen> createState() =>
      _EntriesManagementScreenState();
}

class _EntriesManagementScreenState
    extends ConsumerState<EntriesManagementScreen> {
  String? _selectedParameterId;
  DateTime? _filterDate;

  @override
  Widget build(BuildContext context) {
    final paramsAsync = ref.watch(parametersStreamProvider);
    final allEntriesAsync = ref.watch(allParameterEntriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Entries'),
      ),
      body: Column(
        children: [
          // Filter controls
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Parameter filter
                paramsAsync.when(
                  data: (params) {
                    return DropdownButton<String?>(
                      isExpanded: true,
                      value: _selectedParameterId,
                      hint: const Text('Filter by parameter...'),
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('All Parameters'),
                        ),
                        ...params.map((p) {
                          return DropdownMenuItem<String?>(
                            value: p.id.toString(),
                            child: Text(p.name),
                          );
                        }),
                      ],
                      onChanged: (value) {
                        setState(() => _selectedParameterId = value);
                      },
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (e, s) => Text('Error: $e'),
                ),
                const SizedBox(height: 12),
                // Date filter
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _filterDate == null
                            ? 'All dates'
                            : DateFormat('MMM d, yyyy').format(_filterDate!),
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.calendar_today),
                      label: const Text('Pick Date'),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _filterDate ?? DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now(),
                        );
                        if (picked != null) {
                          setState(() => _filterDate = picked);
                        }
                      },
                    ),
                    if (_filterDate != null)
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          setState(() => _filterDate = null);
                        },
                      ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          // Entries list
          Expanded(
            child: allEntriesAsync.when(
              data: (allEntries) {
                var filtered = allEntries;

                // Filter by parameter
                if (_selectedParameterId != null) {
                  final paramId = int.parse(_selectedParameterId!);
                  filtered = filtered
                      .where((e) => e.parameterId == paramId)
                      .toList();
                }

                // Filter by date
                if (_filterDate != null) {
                  final filterStart = DateTime(
                    _filterDate!.year,
                    _filterDate!.month,
                    _filterDate!.day,
                  );
                  final filterEnd = filterStart.add(const Duration(days: 1));
                  filtered = filtered
                      .where(
                        (e) =>
                            e.date.isAfter(filterStart) &&
                            e.date.isBefore(filterEnd),
                      )
                      .toList();
                }

                // Sort by date descending
                filtered.sort((a, b) => b.date.compareTo(a.date));

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('No entries found'),
                  );
                }

                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final entry = filtered[index];
                    return _buildEntryTile(entry, context, ref, paramsAsync);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, s) => Center(
                child: Text('Error loading entries: $e'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEntryTile(
    ParameterEntry entry,
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<TrackedParameter>> paramsAsync,
  ) {
    return paramsAsync.when(
      data: (params) {
        final param =
            params.firstWhereOrNull((p) => p.id == entry.parameterId);
        final paramName = param?.name ?? 'Unknown';

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: ListTile(
            title: Text(paramName),
            subtitle: Text(DateFormat('MMM d, yyyy - HH:mm').format(entry.date)),
            trailing: SizedBox(
              width: 140,
              child: Text(
                entry.value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onTap: () {
              _showEditDialog(entry, paramName, context, ref);
            },
            onLongPress: () {
              _showDeleteDialog(entry, context, ref);
            },
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (e, s) => const SizedBox.shrink(),
    );
  }

  void _showEditDialog(
    ParameterEntry entry,
    String paramName,
    BuildContext context,
    WidgetRef ref,
  ) {
    final valueController = TextEditingController(text: entry.value);
    final dateController = TextEditingController(
      text: DateFormat('yyyy-MM-dd HH:mm').format(entry.date),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit $paramName'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: dateController,
                decoration: const InputDecoration(
                  labelText: 'Date & Time',
                  border: OutlineInputBorder(),
                ),
                readOnly: true,
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: entry.date,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    dateController.text =
                        DateFormat('yyyy-MM-dd').format(picked);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: valueController,
                decoration: const InputDecoration(
                  labelText: 'Value',
                  border: OutlineInputBorder(),
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newValue = valueController.text.trim();
              if (newValue.isNotEmpty) {
                _updateEntry(entry, newValue, ref);
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(
    ParameterEntry entry,
    BuildContext context,
    WidgetRef ref,
  ) {
    final dateStr = DateFormat('MMM d, yyyy - HH:mm').format(entry.date);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Entry?'),
        content: Text(
          'Delete entry with value "${entry.value}" from $dateStr?\n\nThis cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              _deleteEntry(entry, ref);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _updateEntry(
    ParameterEntry entry,
    String newValue,
    WidgetRef ref,
  ) async {
    try {
      final database = ref.read(appDatabaseProvider);
      final updatedEntry = entry.copyWith(value: newValue);
      await database.updateParameterEntry(updatedEntry);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Entry updated')),
        );
        // Trigger refresh of the list
        ref.invalidate(allParameterEntriesProvider);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating entry: $e')),
        );
      }
    }
  }

  void _deleteEntry(ParameterEntry entry, WidgetRef ref) async {
    try {
      final database = ref.read(appDatabaseProvider);
      await database.deleteParameterEntry(entry.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Entry deleted')),
        );
        // Trigger refresh of the list
        ref.invalidate(allParameterEntriesProvider);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting entry: $e')),
        );
      }
    }
  }
}

// ============ EXTENSION METHODS ============

extension FirstWhereOrNullExtension<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}
