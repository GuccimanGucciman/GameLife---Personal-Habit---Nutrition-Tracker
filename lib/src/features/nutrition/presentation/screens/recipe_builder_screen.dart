import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamelife/src/features/nutrition/domain/models/nutrition_product.dart';
import 'package:gamelife/src/features/nutrition/presentation/providers/nutrition_providers.dart';
import 'package:gamelife/src/features/nutrition/presentation/screens/add_food_screen.dart';

class IngredientEntry {
  final NutritionProduct product;
  double amount;
  IngredientEntry(this.product, this.amount);
}

class RecipeBuilderScreen extends ConsumerStatefulWidget {
  const RecipeBuilderScreen({super.key});

  @override
  ConsumerState<RecipeBuilderScreen> createState() => _RecipeBuilderScreenState();
}

class _RecipeBuilderScreenState extends ConsumerState<RecipeBuilderScreen> {
  final _nameController = TextEditingController();
  final _cookedWeightController = TextEditingController();
  final List<IngredientEntry> _ingredients = [];

  double get _totalRawWeight => _ingredients.fold(0, (sum, item) => sum + item.amount);
  double get _totalCalories => _ingredients.fold(0, (sum, item) => sum + (item.product.calories * item.amount / 100));
  
  void _addIngredient() async {
    final product = await Navigator.of(context).push<NutritionProduct>(
      MaterialPageRoute(builder: (_) => const AddFoodScreen(isSelectionMode: true)),
    );

    if (product != null) {
      _showAmountDialog(product);
    }
  }

  void _showAmountDialog(NutritionProduct product) {
    final controller = TextEditingController(text: '100');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Amount of ${product.name}'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(suffixText: 'g'),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              final amount = double.tryParse(controller.text) ?? 0;
              if (amount > 0) {
                setState(() {
                  _ingredients.add(IngredientEntry(product, amount));
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Dish / Meal')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Dish Name', border: OutlineInputBorder()),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _ingredients.length,
              itemBuilder: (context, index) {
                final item = _ingredients[index];
                return ListTile(
                  title: Text(item.product.name),
                  subtitle: Text('${item.amount.toStringAsFixed(0)}g - ${(item.product.calories * item.amount / 100).toStringAsFixed(0)} kcal'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => setState(() => _ingredients.removeAt(index)),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          Padding(
             padding: const EdgeInsets.all(16.0),
             child: Column(
               children: [
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     const Text('Total Raw Weight:'),
                     Text('${_totalRawWeight.toStringAsFixed(0)} g', style: const TextStyle(fontWeight: FontWeight.bold)),
                   ],
                 ),
                 const SizedBox(height: 8),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     const Text('Total Calories:'),
                     Text('${_totalCalories.toStringAsFixed(0)} kcal', style: const TextStyle(fontWeight: FontWeight.bold)),
                   ],
                 ),
                 const SizedBox(height: 16),
                 TextField(
                   controller: _cookedWeightController,
                   keyboardType: TextInputType.number,
                   decoration: const InputDecoration(
                     labelText: 'Final Cooked Weight (Optional)',
                     hintText: 'Leave empty if same as raw',
                     border: OutlineInputBorder(),
                     suffixText: 'g',
                   ),
                 ),
                 const SizedBox(height: 16),
                 SizedBox(
                   width: double.infinity,
                   child: ElevatedButton(
                     onPressed: _saveRecipe,
                     child: const Text('Save Dish'),
                   ),
                 ),
               ],
             ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addIngredient,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _saveRecipe() async {
     if (_nameController.text.isEmpty || _ingredients.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add name and ingredients')),
        );
        return;
     }
     
     final map = { for (var e in _ingredients) e.product : e.amount };
     final cooked = double.tryParse(_cookedWeightController.text);
     
     final repo = ref.read(nutritionRepositoryProvider);
     await repo.saveRecipe(_nameController.text, map, cooked);
     
     if (mounted) Navigator.pop(context);
  }
}
