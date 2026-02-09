import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:home_widget/home_widget.dart';
import 'package:confetti/confetti.dart';
import 'package:vibration/vibration.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/pixel_calendar_dialog.dart';
import '../../../../data/local/app_database.dart' hide NutritionProduct, NutritionRecipe;
import '../providers/task_providers.dart';
import '../providers/task_controller.dart';
import '../widgets/task_item.dart';
import '../../../stats/presentation/providers/stats_providers.dart';
import '../../../stats/presentation/widgets/parameter_item.dart';
import '../../../stats/presentation/providers/parameters_controller.dart';
import '../../../stats/presentation/screens/stats_graph_screen.dart';
import '../../../settings/presentation/providers/settings_controller.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../../../nutrition/presentation/providers/nutrition_providers.dart';
import '../../../nutrition/presentation/screens/add_food_screen.dart';
import '../../../nutrition/domain/models/nutrition_product.dart';
import '../../../nutrition/domain/models/nutrition_recipe.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  late ConfettiController _screenConfettiController;
  // Track previous completion state to detect "100%" edge
  bool? _wasPreviouslyCompleted;

  @override
  void initState() {
    super.initState();
    _screenConfettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _screenConfettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Only rebuild/check stored providers
    final tasksAsync = ref.watch(tasksStreamProvider);
    final entriesAsync = ref.watch(currentDayEntriesProvider);
    final paramsAsync = ref.watch(parametersStreamProvider);
    final paramEntriesAsync = ref.watch(allParameterEntriesProvider);
    final selectedDate = ref.watch(selectedDateProvider);
    final nutritionAsync = ref.watch(dailyNutritionLogsProvider(selectedDate));
    final settings = ref.watch(settingsControllerProvider);

    String iOSWidgetName = "GameLifeWidget";
    String dataKey = "widgetData";

    // -------------------------------------------------------------
    // Logic to detect 100% completion
    // -------------------------------------------------------------
    final Set<Color> allColors = {};
    if (tasksAsync.hasValue) allColors.addAll(tasksAsync.value!.map((t) => Color(t.color)));
    if (paramsAsync.hasValue) allColors.addAll(paramsAsync.value!.map((p) => Color(p.color)));
    
    final bool allDataLoaded = tasksAsync.hasValue && 
                               entriesAsync.hasValue && 
                               paramsAsync.hasValue && 
                               paramEntriesAsync.hasValue;
    
    if (allDataLoaded) {
      final tasks = tasksAsync.value!;
      final entries = entriesAsync.value!;
      final params = paramsAsync.value!;
      final paramEntries = paramEntriesAsync.value!;
      
      int totalTargets = 0;
      int totalCompleted = 0;

      // Count Task Targets
      for (final task in tasks) {
         final entry = entries.firstWhere(
            (e) => e.taskId == task.id, 
            orElse: () => TaskEntry(id: -1, taskId: task.id, date: DateTime.now(), value: null, count: 0),
         );
         totalTargets += entry.targetCount ?? task.targetCount;
         totalCompleted += entry.count;
      }

      // Count Parameter Targets
      for (final param in params) {
        totalTargets += 1;
        final entry = paramEntries.where((e) => e.parameterId == param.id).firstOrNull;
        if (entry != null && entry.value.isNotEmpty) {
          totalCompleted += 1;
        }
      }

      final bool isCurrentlyCompleted = (totalTargets > 0) && (totalCompleted >= totalTargets);

      // Trigger if we just became complete
      if (isCurrentlyCompleted && (_wasPreviouslyCompleted == false)) {
        // Trigger BIG celebration
        _screenConfettiController.play();
        Vibration.vibrate(duration: 500); // 0.5s vibration
      }
      
      // Update state for next build
      if (totalTargets > 0) {
        _wasPreviouslyCompleted = isCurrentlyCompleted;
      }
    }
    // -------------------------------------------------------------

    String paramHeader = 'Daily Tracking';
    String taskHeader = 'Tasks';
    
    if (paramsAsync.hasValue && paramEntriesAsync.hasValue) {
       final params = paramsAsync.value!;
       final entries = paramEntriesAsync.value!;
       int pTotal = params.length;
       
       // Calculate completed params (needs to match exact paramId)
       int pCompleted = 0;
       for(var p in params) {
         if (entries.any((e) => e.parameterId == p.id && e.value.isNotEmpty)) pCompleted++;
       }
       
       if (pTotal > 0) paramHeader += ' ($pCompleted/$pTotal)';
    }

    if (tasksAsync.hasValue && entriesAsync.hasValue) {
       final tasks = tasksAsync.value!;
       final entries = entriesAsync.value!;
       
       int tTotal = 0;
       int tCompleted = 0;
       
       for (var t in tasks) {
         final entry = entries.where((e) => e.taskId == t.id).firstOrNull ?? 
             TaskEntry(id: -1, taskId: -1, date: DateTime.now(), value: null, count: 0);
         tTotal += entry.targetCount ?? t.targetCount;
         tCompleted += entry.count;
       }
       if (tTotal > 0) taskHeader += ' ($tCompleted/$tTotal)';
    }


    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          title: Text(
            'GameLife - ${selectedDate.day}/${selectedDate.month}',
            style: const TextStyle(fontFamily: 'Jersey10', fontSize: 28),
          ),
          actions: [
            IconButton(
              icon: const Text(
                'T', 
                style: TextStyle(fontFamily: 'Jersey10', fontSize: 28)
              ),
              tooltip: 'Today',
              onPressed: () {
                final now = DateTime.now();
                ref.read(selectedDateProvider.notifier).state = 
                    DateTime(now.year, now.month, now.day, now.hour);
              },
            ),
            IconButton(
              icon: const Text(
                'M', 
                style: TextStyle(fontFamily: 'Jersey10', fontSize: 28)
              ),
              tooltip: 'Month',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => PixelCalendarDialog(initialDate: selectedDate),
                );
              },
            ),
            IconButton(
              icon: const Text(
                '+', 
                style: TextStyle(fontFamily: 'Jersey10', fontSize: 32)
              ),
              tooltip: 'Add',
              onPressed: () => _showAddDialog(context, ref),
            ),
            IconButton(
              icon: const Icon(Icons.show_chart),
              tooltip: 'Statistics',
              onPressed: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const StatsGraphScreen()),
              ),
            ),
             IconButton(
              icon: const Icon(Icons.settings),
              tooltip: 'Settings',
              onPressed: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
          ],
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.translucent,
          child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Graph Section
                 tasksAsync.when(
                  data: (tasks) => entriesAsync.when(
                    data: (entries) => paramsAsync.when(
                      data: (params) => paramEntriesAsync.when(
                        data: (paramEntries) {
                        int totalCompleted = 0;
                        int totalTargets = 0;
                        final List<PieChartSectionData> sections = [];
                        
                        // -----------------------------------------------------
                        // Weighting Logic
                        // -----------------------------------------------------
                        double weightedProgress = 0.0;
                        double k = 0.0;
                        
                        if (settings.progressWeighting == 'balanced') {
                           // "Weighted Items": Count every single checkmark as 1 unit
                           for (final t in tasks) {
                             final entry = entries.firstWhere((e) => e.taskId == t.id, orElse: () => TaskEntry(id: -1, taskId: t.id, date: DateTime.now(), value: null, count: 0));
                             k += (entry.targetCount ?? t.targetCount);
                           }
                           k += params.length;
                        } else if (settings.progressWeighting == 'count_all') {
                           // "Task Focus": 1 Task = 1 Unit, 1 Tracker = 1 Unit
                           k = tasks.length.toDouble() + params.length.toDouble();
                        } else {
                           // "Tracking Unit" (Default): 1 Task = 1 Unit, All Tracking = 1 Unit
                           k = tasks.length.toDouble() + (params.isNotEmpty ? 1.0 : 0.0);
                        }

                        // Process Tasks
                        for (final task in tasks) {
                           final entry = entries.firstWhere(
                              (e) => e.taskId == task.id, 
                              orElse: () => TaskEntry(id: -1, taskId: task.id, date: DateTime.now(), value: null, count: 0),
                           );
                           
                           final int tTarget = entry.targetCount ?? task.targetCount;
                           final int tCount = entry.count;
                           
                           totalTargets += tTarget; // Keep original counters for text only? 
                           // Actually totalTargets above is "globalTargets"
                           totalCompleted += tCount;
                           
                           double taskValue = 0.0;
                           if (settings.progressWeighting == 'balanced') {
                             taskValue = tCount.toDouble();
                           } else {
                             // Percent based (0.0 - 1.0)
                             taskValue = tTarget > 0 ? (tCount / tTarget) : 0.0;
                           }

                           weightedProgress += taskValue;
                           
                           if (taskValue > 0) {
                             // For Pie Chart, we need consistent units. 
                             // If "balanced", taskValue is an integer (e.g. 5).
                             // If "percentage" based, taskValue is 0.5.
                             // The PieChart renders relative values, so mixing ints and doubles is fine 
                             // if the total matches logic.
                             sections.add(PieChartSectionData(
                               value: taskValue, 
                               color: Color(task.color),
                               radius: 20,
                               showTitle: false,
                             ));
                           }
                        }

                        // Process Parameters (Tracking)
                        int trackingCompleted = 0;
                        for (final param in params) {
                          totalTargets += 1; 
                          final entry = paramEntries.where(
                            (e) => e.parameterId == param.id
                          ).firstOrNull;
                          if (entry != null && entry.value.isNotEmpty) {
                            totalCompleted += 1;
                            trackingCompleted += 1;
                          }
                        }
                        
                        double trackingValue = 0.0;
                         if (settings.progressWeighting == 'balanced') {
                             trackingValue = trackingCompleted.toDouble();
                             // Add individual sections if we want colorful tracking? 
                             // For now keeping tracking unified white block
                         } else if (settings.progressWeighting == 'count_all') {
                             trackingValue = trackingCompleted.toDouble();
                         } else {
                             // tracking_unit
                             trackingValue = (params.isNotEmpty) 
                                ? (trackingCompleted / params.length) 
                                : 0.0;
                         }
                        
                        weightedProgress += trackingValue;

                        if (trackingValue > 0) {
                          sections.add(PieChartSectionData(
                            value: trackingValue,
                            color: Colors.white, // Tracking unified color
                            radius: 20,
                            showTitle: false,
                          ));
                        }
                        
                        final double remaining = k - weightedProgress;
                        if (remaining > 0) {
                          sections.add(PieChartSectionData(
                            value: remaining,
                            color: Colors.white10,
                            radius: 15,
                            showTitle: false,
                          ));
                        }

                        Future<void> updateWidget() async {
                          try {
                            await HomeWidget.saveWidgetData<String>(
                              dataKey, 
                              '$weightedProgress/$k', 
                            );
                            
                            // Render Flutter Widget for Lock Screen
                            await HomeWidget.renderFlutterWidget(
                                Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Theme(
                                    data: ThemeData(
                                        brightness: Brightness.dark,
                                        colorScheme: const ColorScheme.dark(secondary: Colors.white),
                                        useMaterial3: true,
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: LockScreenGraph(
                                        progress: k > 0 ? (weightedProgress / k > 1.0 ? 1.0 : weightedProgress / k) : 0,
                                        shape: settings.widgetShape,
                                      ),
                                    ),
                                  ),
                                ),
                                key: 'lock_screen_chart',
                                logicalSize: const Size(43, 43),
                            );

                            await HomeWidget.updateWidget(
                              name: iOSWidgetName,
                              iOSName: iOSWidgetName,
                            );
                          } catch (e) {
                            debugPrint('ERROR RENDERING WIDGET: $e');
                          }
                        }

                        updateWidget();

                        if (k == 0) return const SizedBox.shrink();

                        return SizedBox(
                           height: 200,
                           child: Stack(
                             alignment: Alignment.center,
                             children: [
                               PieChart(
                                 PieChartData(
                                   sections: sections,
                                   sectionsSpace: 2,
                                   centerSpaceRadius: 60,
                                   startDegreeOffset: -90,
                                 ),
                               ),
                               Column(
                                 mainAxisSize: MainAxisSize.min,
                                 children: [
                                   Text(
                                     '${(weightedProgress / k * 100).toInt()}%',
                                     style: const TextStyle(
                                       color: Colors.white, 
                                       fontSize: 32, 
                                       fontWeight: FontWeight.bold
                                     ),
                                   ),
                                   Text(
                                     '$totalCompleted / $totalTargets',
                                     style: const TextStyle(color: Colors.white70),
                                   ),
                                 ],
                               )
                             ],
                           ),
                         );
                      },
                      loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
                      error: (e,s) => listError(e),
                    ),
                    loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
                    error: (e,s) => listError(e),
                  ),
                  loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
                  error: (e,s) => listError(e),
                ),
                loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
                error: (e,s) => listError(e),
              ),


              // Parameters Section
              if (settings.sectionOrder == 'tracking_first') ...[
                 ExpansionTile(
                  title: Text(
                    paramHeader,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  initiallyExpanded: true,
                  children: [
                     paramsAsync.when(
                      data: (params) {
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: params.length,
                          itemBuilder: (context, index) {
                            return ParameterItem(parameter: params[index]);
                          },
                        );
                      },
                      loading: () => const SizedBox(),
                      error: (e,s) => listError(e),
                    ),
                  ],
                ),
              ],

              // Nutrition Section
               nutritionAsync.when(
                data: (logs) {
                    double tCals = 0;
                    double tProt = 0;
                    double tCarbs = 0;
                    double tFats = 0;
                    double tFiber = 0;
                    
                    for (final row in logs) {
                       final product = row['product'] as NutritionProduct?;
                       final recipe = row['recipe'] as NutritionRecipe?;
                       final fiber = row['fiber'] as double? ?? 0;
                       final dynamic log = row['log']; 
                       final double amount = log.amount;
                       
                       if (product != null) {
                         final ratio = amount / 100.0;
                         tCals += product.calories * ratio;
                         tProt += product.proteins * ratio;
                         tCarbs += product.carbs * ratio;
                         tFats += product.fats * ratio;
                         tFiber += fiber;
                       } else if (recipe != null) {
                           final weight = recipe.finalCookedWeight ?? recipe.totalRawWeight;
                           if (weight > 0) {
                              final ratio = amount / weight;
                              tCals += recipe.totalCalories * ratio;
                              tProt += recipe.totalProtein * ratio;
                              tCarbs += recipe.totalCarbs * ratio;
                              tFats += recipe.totalFat * ratio;
                              tFiber += fiber;
                           }
                       }
                    }

                    return ExpansionTile(
                      title: Text(
                        'Nutrition (${tCals.toStringAsFixed(0)} kcal)', 
                        style: Theme.of(context).textTheme.headlineSmall
                      ),
                      initiallyExpanded: true,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                          child: Column(
                            children: [
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                                 children: [
                                    Column(children: [const Text('Protein', style: TextStyle(fontWeight: FontWeight.bold)), Text('${tProt.toStringAsFixed(1)}g', style: const TextStyle(color: Colors.redAccent))]),
                                    Column(children: [const Text('Carbs', style: TextStyle(fontWeight: FontWeight.bold)), Text('${tCarbs.toStringAsFixed(1)}g', style: const TextStyle(color: Colors.greenAccent))]),
                                    Column(children: [const Text('Fats', style: TextStyle(fontWeight: FontWeight.bold)), Text('${tFats.toStringAsFixed(1)}g', style: const TextStyle(color: Colors.orangeAccent))]),
                                 ],
                               ),
                               const SizedBox(height: 8),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                                 children: [
                                   Column(children: [const Text('Fiber', style: TextStyle(fontWeight: FontWeight.bold)), Text('${tFiber.toStringAsFixed(1)}g', style: const TextStyle(color: Colors.cyanAccent))]),
                                 ],
                               ),
                               const SizedBox(height: 12),
                               ElevatedButton.icon(
                                 icon: const Icon(Icons.add),
                                 label: const Text('Add Food'),
                                 onPressed: () {
                                     Navigator.push(
                                       context,
                                       MaterialPageRoute(builder: (_) => const AddFoodScreen()),
                                     );
                                 },
                               ),
                            ],
                          ),
                        ),
                      ],
                    );
                },
                loading: () => const SizedBox(),
                error: (e,s) => listError(e),
              ),

              // Tasks Section (Collapsible)
              ExpansionTile(
                title: Text(
                  taskHeader,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                initiallyExpanded: true,
                children: [
                   tasksAsync.when(
                    data: (tasks) {
                      if (tasks.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(child: Text('No tasks yet. Add one!')),
                        );
                      }
                      
                      return entriesAsync.when(
                         data: (entries) {
                           final List<Widget> taskWidgets = [];
                           int i = 0;
                           
                           while (i < tasks.length) {
                             final taskA = tasks[i];
                             final entryA = entries.firstWhere(
                               (e) => e.taskId == taskA.id, 
                               orElse: () => TaskEntry(id: -1, taskId: taskA.id, date: DateTime.now(), value: null, count: 0),
                             );
                             final int countA = entryA.targetCount ?? taskA.targetCount;
                             
                             // Determine if Task A is "compact" (e.g., targetCount <= 4)
                             // You can adjust this threshold or add more logic (e.g. title length)
                             final bool isCompactA = countA <= 4;
                             
                             if (isCompactA && i + 1 < tasks.length) {
                               final taskB = tasks[i+1];
                               final entryB = entries.firstWhere(
                                 (e) => e.taskId == taskB.id, 
                                 orElse: () => TaskEntry(id: -1, taskId: taskB.id, date: DateTime.now(), value: null, count: 0),
                               );
                               final int countB = entryB.targetCount ?? taskB.targetCount;
                               final bool isCompactB = countB <= 4;
                               
                               if (isCompactB) {
                                 // Pair them in a Row
                                 taskWidgets.add(
                                   Row(
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                       Expanded(
                                         child: TaskItem(
                                           task: taskA.copyWith(targetCount: countA),
                                           progressString: entryA.value,
                                           // Left item: 16 left margin, 4 right margin (gap = 8)
                                           margin: const EdgeInsets.only(left: 16, right: 4, top: 8, bottom: 8),
                                         ),
                                       ),
                                       Expanded(
                                         child: TaskItem(
                                           task: taskB.copyWith(targetCount: countB),
                                           progressString: entryB.value,
                                           // Right item: 4 left margin, 16 right margin (gap = 8)
                                           margin: const EdgeInsets.only(left: 4, right: 16, top: 8, bottom: 8),
                                         ),
                                       ),
                                     ],
                                   )
                                 );
                                 i += 2;
                                 continue;
                               }
                             }
                             
                             // Default: Full width
                             taskWidgets.add(
                               TaskItem(
                                 task: taskA.copyWith(targetCount: countA),
                                 progressString: entryA.value,
                                 // Default margin
                                 margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                               )
                             );
                             i++;
                           }

                           return Column(
                             children: taskWidgets,
                           );
                         },
                         loading: () => const Center(child: CircularProgressIndicator()),
                         error: (e, st) => listError(e),
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, st) => listError(e),
                  ),
                ],
              ),
              
              // Parameters Section (If Tasks First)
              if (settings.sectionOrder != 'tracking_first') ...[
                 ExpansionTile(
                  title: Text(
                    paramHeader,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  initiallyExpanded: true,
                  children: [
                     paramsAsync.when(
                      data: (params) {
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: params.length,
                          itemBuilder: (context, index) {
                            return ParameterItem(parameter: params[index]);
                          },
                        );
                      },
                      loading: () => const SizedBox(),
                      error: (e,s) => listError(e),
                    ),
                  ],
                ),
              ],
            ],
          ),

            ),          
          // Confetti Overlay
          Align(
            alignment: Alignment.center,
            child: ConfettiWidget(
          confettiController: _screenConfettiController,
          blastDirectionality: BlastDirectionality.explosive,
          shouldLoop: false,
            colors: allColors.isNotEmpty 
                ? allColors.toList() 
                : const [Colors.green, Colors.blue, Colors.pink, Colors.orange, Colors.purple],
          numberOfParticles: 50, // Explosion
          minBlastForce: 10,
          maxBlastForce: 30, // High force for explosion
          minimumSize: const Size(2, 2), // Small
          maximumSize: const Size(6, 6), // Small
          gravity: 0.1, 
          ),
          ),
          ],        ),),

      ),
    );
  }

  void _showAddDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) => const AddItemDialog(),
    );
  }

  Widget listError(Object e) => Center(child: Text('Error: $e'));

}

class AddItemDialog extends ConsumerStatefulWidget {
  final Task? existingTask;
  final TrackedParameter? existingParameter;
  const AddItemDialog({super.key, this.existingTask, this.existingParameter});

  @override
  ConsumerState<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends ConsumerState<AddItemDialog> {
  late int _type; // 0=Task, 1=Parameter
  late TextEditingController _titleController;
  
  // Task specific
  int _targetCount = 1;
  int _selectedColor = 0xFF00FF00;
  String _selectedIcon = 'star';
  bool _isSpecificDay = false;

  // Parameter specific
  int _paramType = 2; // 0=Number, 1=Text, 2=Scale

  final List<int> _colors = const [
    0xFF00FF00, // Green
    0xFFFF00FF, // Magenta
    0xFF00FFFF, // Cyan
    0xFFFF0000, // Red
    0xFFFFFF00, // Yellow
    0xFF0000FF, // Blue
    0xFFFFFFFF, // White
    0xFFFF9800, // Orange
    0xFF9C27B0, // Purple
    0xFF009688, // Teal
    0xFFAEEA00, // Lime
    0xFF3F51B5, // Indigo
    0xFF795548, // Brown
    0xFF9E9E9E, // Grey
    0xFFFF5722, // Deep Orange
  ];

  @override
  void initState() {
    super.initState();
    final task = widget.existingTask;
    final param = widget.existingParameter;
    
    if (param != null) {
      _type = 1;
      _titleController = TextEditingController(text: param.name);
      _paramType = param.type;
      _selectedColor = param.color; // Assuming params have color
    } else {
      _type = 0; // Default to task
      if (task != null) {
        _titleController = TextEditingController(text: task.title);
        _targetCount = task.targetCount;
        _selectedColor = task.color;
        _selectedIcon = task.icon;
        if (task.specificDate != null) {
          _isSpecificDay = true;
        }
      } else {
        _titleController = TextEditingController();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEditingTask = widget.existingTask != null;
    final bool isEditingParam = widget.existingParameter != null;
    final bool isEditing = isEditingTask || isEditingParam;

    return AlertDialog(
      title: Text(isEditing ? 'Edit Item' : 'Add New'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isEditing)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SegmentedButton<int>(
                  style: SegmentedButton.styleFrom(
                    backgroundColor: Colors.grey[900],
                    selectedForegroundColor: Colors.black,
                    selectedBackgroundColor: Color(_selectedColor),
                    shape: const BeveledRectangleBorder(
                      side: BorderSide(color: Color(0xFF444444), width: 2),
                    ),
                  ),
                  segments: const [
                    ButtonSegment(value: 0, label: Text('Task')),
                    ButtonSegment(value: 1, label: Text('Tracker')),
                  ],
                  selected: {_type},
                  onSelectionChanged: (s) => setState(() => _type = s.first),
                ),
              ),
            
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: _type == 0 ? 'Title' : 'Parameter Name',
              ),
            ),
            const SizedBox(height: 16),

            if (_type == 0) ...[
              // Task Settings
              CheckboxListTile(
                 title: const Text('Just for today?'),
                 subtitle: const Text('Task will only appear on this date'),
                 value: _isSpecificDay,
                 onChanged: (v) => setState(() => _isSpecificDay = v!),
                 contentPadding: EdgeInsets.zero,
                 controlAffinity: ListTileControlAffinity.leading,
              ),

              TextFormField(
                initialValue: _targetCount.toString(),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Target per day'),
                onChanged: (v) {
                  final val = int.tryParse(v);
                  if (val != null && val > 0) {
                    setState(() => _targetCount = val);
                  }
                },
              ),
              const SizedBox(height: 16),
              
              const Text('Color', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _colors.map((c) => GestureDetector(
                  onTap: () => setState(() => _selectedColor = c),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Color(c),
                      border: _selectedColor == c 
                        ? Border.all(color: Colors.white, width: 2)
                        : null,
                    ),
                  ),
                )).toList(),
              ),
              const SizedBox(height: 16),

              const Text('Icon', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: kTaskIcons.entries.map((e) => GestureDetector(
                  onTap: () => setState(() => _selectedIcon = e.key),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _selectedIcon == e.key ? Colors.white24 : Colors.transparent,
                      border: Border.all(color: Colors.grey[800]!),
                    ),
                    child: e.key == 'tooth' 
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SvgPicture.asset(
                            'assets/icons/tooth.svg',
                            colorFilter: ColorFilter.mode(Color(_selectedColor), BlendMode.srcIn),
                          ),
                        )
                      : Icon(e.value, color: Color(_selectedColor)),
                  ),
                )).toList(),
              ),

            ] else ...[
              // Tracker Settings
              // We should allow picking color for trackers too!
              const Text('Color', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _colors.map((c) => GestureDetector(
                  onTap: () => setState(() => _selectedColor = c),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Color(c),
                      border: _selectedColor == c 
                        ? Border.all(color: Colors.white, width: 2)
                        : null,
                    ),
                  ),
                )).toList(),
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<int>(
                value: _paramType,
                items: const [
                  DropdownMenuItem(value: 0, child: Text('Number')),
                  DropdownMenuItem(value: 1, child: Text('Text')),
                  DropdownMenuItem(value: 2, child: Text('Scale (1-10)')),
                  DropdownMenuItem(value: 3, child: Text('Image')),
                ],
                onChanged: (v) => setState(() => _paramType = v!),
                decoration: const InputDecoration(labelText: 'Input Type'),
              )
            ]
          ],
        ),
      ),
      actions: [
        if (isEditing)
          TextButton(
            onPressed: () {
              // Confirm Delete
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Delete Item?'),
                  content: const Text('This cannot be undone.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        if (isEditingTask) {
                          ref.read(taskControllerProvider).deleteTask(widget.existingTask!);
                        } else if (isEditingParam) {
                          ref.read(parametersControllerProvider).deleteParameter(widget.existingParameter!);
                        }
                        Navigator.pop(ctx); // Close confirm
                        Navigator.pop(context); // Close edit dialog
                      },
                      child: const Text('Delete', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            if (_titleController.text.isEmpty) return;
            
            if (isEditingTask) {
              // Edit Task
              ref.read(taskControllerProvider).updateTask(
                widget.existingTask!,
                title: _titleController.text,
                color: _selectedColor,
                targetCount: _targetCount,
                icon: _selectedIcon,
              );
            } else if (isEditingParam) {
              // Edit Parameter
              ref.read(parametersControllerProvider).updateParameter(
                widget.existingParameter!,
                name: _titleController.text,
                color: _selectedColor,
                type: _paramType,
              );
            } else {
              // Add New
              if (_type == 0) {
                 DateTime? specificDate;
                 if (_isSpecificDay) {
                   final selectedDate = ref.read(selectedDateProvider);
                   specificDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                 }

                 ref.read(taskControllerProvider).addTask(
                   _titleController.text,
                   _selectedColor,
                   targetCount: _targetCount,
                   icon: _selectedIcon,
                   specificDate: specificDate,
                 );
              } else {
                 ref.read(parametersControllerProvider).createParameter(
                   _titleController.text,
                   _paramType,
                   _selectedColor, // Use selected color
                 );
              }
            }
            Navigator.pop(context);
          },
          child: Text(isEditing ? 'Save' : 'Add'),
        ),
      ],
    );
  }
}

class LockScreenGraph extends StatelessWidget {
  final double progress;
  final String shape;
  
  const LockScreenGraph({
    super.key, 
    required this.progress, 
    this.shape = 'heart',
  });
  
  @override 
  Widget build(BuildContext context) {
    if (shape == 'circle') {
       return Container(
        width: 43,
        height: 43,
        color: Colors.transparent,
        child: Center(
          child: Stack(
             alignment: Alignment.center,
             children: [
               CircularProgressIndicator(
                 value: progress,
                 color: Colors.white,
                 backgroundColor: Colors.white24, 
               ),
               Text(
                 '${(progress * 100).toInt()}%',
                 style: const TextStyle(
                   color: Colors.white, 
                   fontSize: 10, 
                   decoration: TextDecoration.none, 
                 ),
               )
             ]
          ),
        )
      );
    }

    if (shape == 'square') {
       return Container(
        width: 43,
        height: 43,
        color: Colors.transparent,
        child: Center(
          child: Stack(
             alignment: Alignment.center,
             children: [
               LinearProgressIndicator(
                 value: progress,
                 color: Colors.white,
                 backgroundColor: Colors.white24,
                 minHeight: 43,
               ),
               Text(
                 '${(progress * 100).toInt()}%',
                 style: const TextStyle(
                   color: Colors.black, 
                   fontSize: 12, 
                   decoration: TextDecoration.none,
                 ),
               )
             ]
          ),
        )
      );
    }
    
    // Custom Painters
    CustomPainter? painter;
    if (shape == 'potion') {
      painter = _PotionPainter(progress);
    } else {
      // Default to heart
      painter = _PixelHeartPainter(progress);
    }

    return Container(
      width: 43,
      height: 43,
      color: Colors.transparent,
      child: CustomPaint(
        painter: painter,
      ),
    );
  }
}

class _PotionPainter extends CustomPainter {
  final double progress;
  _PotionPainter(this.progress);

  static const List<String> pattern = [
    "      000      ",
    "      000      ",
    "     00000     ",
    "    0000000    ",
    "   000000000   ",
    "   000000000   ",
    "   000000000   ",
    "   000000000   ",
    "    0000000    ",
    "     00000     ", 
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final double pixelSize = size.width / 15; 
    final double offsetX = (size.width - (15 * pixelSize)) / 2;
    final double offsetY = (size.height - (10 * pixelSize)) / 2;

    int totalPixels = 0;
    for(var row in pattern) totalPixels += row.replaceAll(' ', '').length;
    int pixelsToFill = (totalPixels * progress).clamp(0.0, totalPixels.toDouble()).round();
    
    // Draw Outline
    paint.color = Colors.white24;
    for (int y = 0; y < pattern.length; y++) {
      for (int x = 0; x < pattern[y].length; x++) {
        if (pattern[y][x] == '0') {
           canvas.drawRect(Rect.fromLTWH(offsetX + x*pixelSize, offsetY + y*pixelSize, pixelSize-0.5, pixelSize-0.5), paint);
        }
      }
    }

    // Draw Fill
    paint.color = Colors.white;
    int filledCount = 0;
    for (int y = pattern.length - 1; y >= 0; y--) {
      for (int x = 0; x < pattern[y].length; x++) {
        if (pattern[y][x] == '0' && filledCount < pixelsToFill) {
             canvas.drawRect(Rect.fromLTWH(offsetX + x*pixelSize, offsetY + y*pixelSize, pixelSize-0.5, pixelSize-0.5), paint);
             filledCount++;
        }
      }
    }
  }

  @override
  bool shouldRepaint(_PotionPainter oldDelegate) => oldDelegate.progress != progress;
}


class _PixelHeartPainter extends CustomPainter {
  final double progress;
  _PixelHeartPainter(this.progress);

  static const List<String> heartPattern = [
    "  00   00  ",
    " 0000 0000 ",
    "00000000000",
    "00000000000",
    " 000000000 ",
    "  0000000  ",
    "   00000   ",
    "    000    ",
    "     0     ",
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Fit 11 pixels wide + padding (13 units total width)
    final double pixelSize = size.width / 13; 
    
    final double offsetX = (size.width - (11 * pixelSize)) / 2;
    // Fit 9 pixels high
    final double offsetY = (size.height - (9 * pixelSize)) / 2;

    int totalPixels = 0;
    for(var row in heartPattern) {
      totalPixels += row.replaceAll(' ', '').length;
    }
    
    int pixelsToFill = (totalPixels * progress).clamp(0.0, totalPixels.toDouble()).round();

    // 1. Draw Background (Faint grid)
    paint.color = Colors.white24;
    for (int y = 0; y < heartPattern.length; y++) {
      for (int x = 0; x < heartPattern[y].length; x++) {
        if (heartPattern[y][x] == '0') {
           canvas.drawRect(
             Rect.fromLTWH(offsetX + x * pixelSize, offsetY + y * pixelSize, pixelSize - 0.5, pixelSize - 0.5),
             paint
           );
        }
      }
    }

    // 2. Draw Fill (Bottom to Top)
    paint.color = Colors.white;
    int filledCount = 0;
    
    for (int y = heartPattern.length - 1; y >= 0; y--) {
      for (int x = 0; x < heartPattern[y].length; x++) {
        if (heartPattern[y][x] == '0') {
          if (filledCount < pixelsToFill) {
             canvas.drawRect(
               Rect.fromLTWH(offsetX + x * pixelSize, offsetY + y * pixelSize, pixelSize - 0.5, pixelSize - 0.5),
               paint
             );
             filledCount++;
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(_PixelHeartPainter oldDelegate) => oldDelegate.progress != progress;
}

