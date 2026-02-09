import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamelife/src/features/nutrition/domain/models/nutrition_product.dart';
import 'package:gamelife/src/features/nutrition/presentation/providers/nutrition_providers.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  final NutritionProduct product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  late TextEditingController _amountController;
  late double _amount;
  
  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _amount = p.servingSize;
    _amountController = TextEditingController(text: _amount.toStringAsFixed(0));
    _amountController.addListener(() {
      setState(() {
        _amount = double.tryParse(_amountController.text) ?? 0;
      });
    });
  }
  
  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final ratio = _amount / 100.0;

    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (p.imageUrl != null)
              Image.network(p.imageUrl!, height: 200),
            
            const SizedBox(height: 20),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Package Size: ${p.servingSize.toStringAsFixed(0)}${p.unit}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Nutrition per 100${p.unit == 'ml' ? 'ml' : 'g'}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount (${p.unit})',
                hintText: p.servingSize.toStringAsFixed(0),
                border: const OutlineInputBorder(),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text('Nutrition for ${_amount.toStringAsFixed(0)}${p.unit}', style: Theme.of(context).textTheme.titleLarge),
                    const Divider(),
                    _row('Calories', '${(p.calories * ratio).toStringAsFixed(0)} kcal'),
                    _row('Protein', '${(p.proteins * ratio).toStringAsFixed(1)}g'),
                    _row('Carbs', '${(p.carbs * ratio).toStringAsFixed(1)}g'),
                    _row('Fat', '${(p.fats * ratio).toStringAsFixed(1)}g'),
                    _row('Fiber', '${(p.fiber * ratio).toStringAsFixed(1)}g'),
                    if (p.sodium > 0)
                      _row('Sodium', '${(p.sodium * ratio).toStringAsFixed(0)}mg'),
                    if (p.sugars > 0)
                      _row('Sugars', '${(p.sugars * ratio).toStringAsFixed(1)}g'),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.check),
                label: const Text('Add to Log'),
                onPressed: () async {
                  final repo = ref.read(nutritionRepositoryProvider);
                  await repo.logProduct(DateTime.now(), p, _amount, 0); // Default Meal type 0 for now
                  if (mounted) {
                    Navigator.of(context).popUntil((route) => route.settings.name == null); // Pop back to dash? Or simple pop
                    Navigator.of(context).pop(); // Back to Add Food
                    Navigator.of(context).pop(); // Back to Dash
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}
