import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamelife/src/features/nutrition/presentation/providers/nutrition_providers.dart';
import 'package:intl/intl.dart';
import 'package:gamelife/src/features/nutrition/presentation/screens/add_food_screen.dart';

class NutritionDashboard extends ConsumerWidget {
  const NutritionDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = DateTime.now(); // TODO: Allow date selection
    final logsAsync = ref.watch(dailyNutritionLogsProvider(date));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrition'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {
              // Date Picker
            },
          ),
        ],
      ),
      body: logsAsync.when(
        data: (logs) {
          double totalCals = 0;
          double totalProtein = 0;
          double totalCarbs = 0;
          double totalFat = 0;

          for (final item in logs) {
            final log = item['log'];
            final product = item['product'];
            final recipe = item['recipe'];
            
            if (product != null) {
              final ratio = log.amount / 100.0;
              totalCals += product.calories * ratio;
              totalProtein += product.proteins * ratio;
              totalCarbs += product.carbs * ratio;
              totalFat += product.fats * ratio;
            } else if (recipe != null) {
              final batchWeight = recipe.totalRawWeight;
              // Avoid division by zero
              if (batchWeight > 0) {
                final ratio = log.amount / batchWeight;
                totalCals += (recipe.totalCalories ?? 0) * ratio;
                totalProtein += (recipe.totalProtein ?? 0) * ratio;
                totalCarbs += (recipe.totalCarbs ?? 0) * ratio;
                totalFat += (recipe.totalFat ?? 0) * ratio;
              }
            }
          }

          final grouped = <int, List<dynamic>>{};
          for (var item in logs) {
             final type = item['log'].mealType;
             grouped.putIfAbsent(type, () => []).add(item);
          }

          return Column(
            children: [
              _buildSummary(totalCals, totalProtein, totalCarbs, totalFat),
              Expanded(
                child: ListView(
                  children: [
                    _buildMealSection(context, 'Breakfast', grouped[0] ?? []),
                    _buildMealSection(context, 'Lunch', grouped[1] ?? []),
                    _buildMealSection(context, 'Dinner', grouped[2] ?? []),
                    _buildMealSection(context, 'Snacks', grouped[3] ?? []),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddFoodScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildMealSection(BuildContext context, String title, List<dynamic> items) {
    if (items.isEmpty) return const SizedBox.shrink();

    double sectionCals = 0;
    // Calculate section total
    for (final item in items) {
       final log = item['log'];
       final product = item['product'];
       final recipe = item['recipe'];
       if (product != null) {
          sectionCals += product.calories * log.amount / 100.0;
       } else if (recipe != null) {
          final batchWeight = recipe.totalRawWeight;
          if (batchWeight > 0) {
             sectionCals += (recipe.totalCalories ?? 0) * (log.amount / batchWeight);
          }
       }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
               Text('${sectionCals.toStringAsFixed(0)} kcal', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            ],
          ),
        ),
        ...items.map((item) {
            final log = item['log'];
            final product = item['product'];
            final recipe = item['recipe'];
            
            String name = 'Unknown';
            String calories = '0';
            
            if (product != null) {
              name = product.name;
              calories = (product.calories * log.amount / 100).toStringAsFixed(0);
            } else if (recipe != null) {
              name = recipe.name;
              final batchWeight = recipe.totalRawWeight;
              if (batchWeight > 0) {
                 final ratio = log.amount / batchWeight;
                 calories = ((recipe.totalCalories ?? 0) * ratio).toStringAsFixed(0);
              }
            } else {
               return const SizedBox.shrink(); 
            }

            return ListTile(
              title: Text(name),
              subtitle: Text('${log.amount.toStringAsFixed(0)}g'),
              trailing: Text('$calories kcal'),
              dense: true,
            );
        }),
        const Divider(),
      ],
    );
  }

  Widget _buildSummary(double cals, double p, double c, double f) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Calories: ${cals.toStringAsFixed(0)}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _macro('Protein', p, Colors.red),
                _macro('Carbs', c, Colors.green),
                _macro('Fat', f, Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _macro(String label, double val, Color color) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        Text('${val.toStringAsFixed(1)}g'),
      ],
    );
  }
}
