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
              final batchWeight = recipe.finalCookedWeight ?? recipe.totalRawWeight;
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

          return Column(
            children: [
              _buildSummary(totalCals, totalProtein, totalCarbs, totalFat),
              Expanded(
                child: ListView.builder(
                  itemCount: logs.length,
                  itemBuilder: (context, index) {
                    final item = logs[index];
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
                      final batchWeight = recipe.finalCookedWeight ?? recipe.totalRawWeight;
                      if (batchWeight > 0) {
                         final ratio = log.amount / batchWeight;
                         calories = ((recipe.totalCalories ?? 0) * ratio).toStringAsFixed(0);
                      }
                    } else {
                       return const SizedBox.shrink(); 
                    }

                    return ListTile(
                      title: Text(name),
                      subtitle: Text('${log.amount.toStringAsFixed(0)}g - ${log.mealType == 0 ? "Breakfast" : "Meal"}'),
                      trailing: Text('$calories kcal'),
                    );
                  },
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
