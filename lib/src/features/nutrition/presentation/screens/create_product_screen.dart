import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamelife/src/features/nutrition/domain/models/nutrition_product.dart';
import 'package:gamelife/src/features/nutrition/presentation/providers/nutrition_providers.dart';
import 'package:gamelife/src/features/nutrition/presentation/screens/product_detail_screen.dart';

class CreateProductScreen extends ConsumerStatefulWidget {
  const CreateProductScreen({super.key});

  @override
  ConsumerState<CreateProductScreen> createState() => _CreateProductScreenState();
}

class _CreateProductScreenState extends ConsumerState<CreateProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _calsCtrl = TextEditingController();
  final _protCtrl = TextEditingController();
  final _carbsCtrl = TextEditingController();
  final _fatCtrl = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Custom Food')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            const Text('Per 100g Values:'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _numField(_calsCtrl, 'Calories')),
                const SizedBox(width: 8),
                Expanded(child: _numField(_protCtrl, 'Protein (g)')),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _numField(_carbsCtrl, 'Carbs (g)')),
                const SizedBox(width: 8),
                Expanded(child: _numField(_fatCtrl, 'Fat (g)')),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _save,
              child: const Text('Save & Continue'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _numField(TextEditingController ctrl, String label) {
    return TextFormField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label),
      validator: (v) => v!.isEmpty ? 'Required' : null,
    );
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final product = NutritionProduct(
        barcode: 'custom_${DateTime.now().millisecondsSinceEpoch}', // Generate a unique local ID
        name: _nameCtrl.text,
        calories: double.parse(_calsCtrl.text),
        proteins: double.parse(_protCtrl.text),
        carbs: double.parse(_carbsCtrl.text),
        fats: double.parse(_fatCtrl.text),
        brand: 'Custom',
      );
      
      // Save to DB via repo is handled when "logging" or we can explicitly save here.
      // But typically we want to return this product to the previous screen (AddFood or RecipeBuilder)
      
      // We should probably save it to the DB so it appears in searches later.
      ref.read(nutritionRepositoryProvider).saveProduct(product);
      
      // Navigate to detail for logging amount
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
      );
    }
  }
}
