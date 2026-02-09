import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamelife/src/features/nutrition/domain/models/nutrition_product.dart';
import 'package:gamelife/src/features/nutrition/domain/models/nutrition_recipe.dart';
import 'package:gamelife/src/features/nutrition/presentation/providers/nutrition_providers.dart';
import 'package:gamelife/src/features/nutrition/presentation/screens/barcode_scanner_screen.dart';
import 'package:gamelife/src/features/nutrition/presentation/screens/create_product_screen.dart';
import 'package:gamelife/src/features/nutrition/presentation/screens/product_detail_screen.dart';
import 'package:gamelife/src/features/nutrition/presentation/screens/recipe_builder_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddFoodScreen extends ConsumerStatefulWidget {
  final bool isSelectionMode;
  const AddFoodScreen({super.key, this.isSelectionMode = false});

  @override
  ConsumerState<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends ConsumerState<AddFoodScreen> {
  static const _pinnedProductsKey = 'pinned_products';
  static const _pinnedRecipesKey = 'pinned_recipes';

  final _searchController = TextEditingController();
  List<NutritionProduct> _products = [];
  List<NutritionRecipe> _recipes = [];
  bool _isLoading = false;
  String _query = '';
  Set<String> _pinnedProducts = {};
  Set<int> _pinnedRecipes = {};

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _query = _searchController.text.trim());
    });
    _loadPinned();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final repo = ref.read(nutritionRepositoryProvider);
      final products = await repo.getProducts();
      final recipes = await repo.getRecipes();
      products.sort((a, b) => a.name.compareTo(b.name));
      recipes.sort((a, b) => a.name.compareTo(b.name));
      if (mounted) {
        setState(() {
          _products = products;
          _recipes = recipes;
        });
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _loadPinned() async {
    final prefs = await SharedPreferences.getInstance();
    final products = prefs.getStringList(_pinnedProductsKey) ?? <String>[];
    final recipes = prefs.getStringList(_pinnedRecipesKey) ?? <String>[];
    setState(() {
      _pinnedProducts = products.toSet();
      _pinnedRecipes = recipes.map(int.parse).toSet();
    });
  }

  Future<void> _togglePinnedProduct(String barcode) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_pinnedProducts.contains(barcode)) {
        _pinnedProducts.remove(barcode);
      } else {
        _pinnedProducts.add(barcode);
      }
    });
    await prefs.setStringList(_pinnedProductsKey, _pinnedProducts.toList());
  }

  Future<void> _togglePinnedRecipe(int id) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_pinnedRecipes.contains(id)) {
        _pinnedRecipes.remove(id);
      } else {
        _pinnedRecipes.add(id);
      }
    });
    final values = _pinnedRecipes.map((e) => e.toString()).toList();
    await prefs.setStringList(_pinnedRecipesKey, values);
  }

  Future<void> _deleteRecipe(NutritionRecipe recipe) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Dish?'),
        content: Text('Are you sure you want to delete "${recipe.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      try {
        final repo = ref.read(nutritionRepositoryProvider);
        await repo.deleteRecipe(recipe.id);
        await _loadData();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Deleted "${recipe.name}"')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error deleting recipe: $e')),
          );
        }
      }
    }
  }

  Future<void> _deleteProduct(NutritionProduct product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Ingredient?'),
        content: Text('Are you sure you want to delete "${product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      try {
        final repo = ref.read(nutritionRepositoryProvider);
        await repo.deleteProduct(product.barcode);
        await _loadData();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Deleted "${product.name}"')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error deleting product: $e')),
          );
        }
      }
    }
  }

  List<NutritionProduct> get _filteredProducts {
    if (_query.isEmpty) return _products;
    return _products
        .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  List<NutritionRecipe> get _filteredRecipes {
    if (_query.isEmpty) return _recipes;
    return _recipes
        .where((r) => r.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  void _onProductSelected(NutritionProduct product) {
    if (widget.isSelectionMode) {
      Navigator.of(context).pop(product);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
    );
  }

  void _onRecipeSelected(NutritionRecipe recipe) async {
    if (widget.isSelectionMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cannot add a dish as an ingredient.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    final repo = ref.read(nutritionRepositoryProvider);
    final ingredients = await repo.getRecipeIngredients(recipe.id);
    setState(() => _isLoading = false);

    if (!mounted) return;

    await showDialog(
      context: context,
      builder: (ctx) => _RecipeLogDialog(
        recipe: recipe,
        initialIngredients: ingredients,
        onLog: (finalIngredients) async {
          // Log each ingredient individually
          for (final entry in finalIngredients.entries) {
             await repo.logProduct(DateTime.now(), entry.key, entry.value, 0); // TODO: MealType
          }
          if (mounted) {
             Navigator.of(context).pop(); // Close screen mainly
          }
        },
      ),
    );
  }

  void _openManualMacroDialog() {
    showDialog(
      context: context,
      builder: (ctx) => const _ManualMacroDialog(),
    );
  }

  Future<void> _handleBarcode(String barcode) async {
    setState(() => _isLoading = true);
    try {
      final repo = ref.read(nutritionRepositoryProvider);
      final product = await repo.getProduct(barcode);

      print(product);

      if (!mounted) return;

      if (product == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product not found!')),
        );
        return;
      }

      await repo.saveProduct(product);
      await _loadData();

      final defaultAmount = product.servingSize > 0 ? product.servingSize : 100.0;
      final unit = product.unit.isNotEmpty ? product.unit : 'g';
      final controller = TextEditingController(text: defaultAmount.toStringAsFixed(0));
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Add ${product.name}?'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Amount ($unit)'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Save Only'),
            ),
            TextButton(
              onPressed: () async {
                final parsed = double.tryParse(controller.text.trim());
                final amount = (parsed == null || parsed <= 0)
                    ? defaultAmount
                    : parsed;
                await repo.logProduct(DateTime.now(), product, amount, 0);
                if (mounted) {
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                }
              },
              child: const Text('Add to Log'),
            ),
          ],
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _buildPinnedSection(
    List<NutritionRecipe> pinnedRecipes,
    List<NutritionProduct> pinnedProducts,
  ) {
    if (pinnedRecipes.isEmpty && pinnedProducts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pinned', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...pinnedRecipes.map(_buildRecipeTile),
            ...pinnedProducts.map(_buildProductTile),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipeTile(NutritionRecipe recipe) {
    final weight = recipe.totalRawWeight;
    final isPinned = _pinnedRecipes.contains(recipe.id);
    return InkWell(
      onTap: () => _onRecipeSelected(recipe),
      onDoubleTap: () => _togglePinnedRecipe(recipe.id),
      onLongPress: () => _deleteRecipe(recipe),
      child: ListTile(
        leading: const Icon(Icons.restaurant),
        title: Text(recipe.name),
        subtitle: Text(
          '${recipe.totalCalories.toStringAsFixed(0)} kcal (Batch: ${weight.toStringAsFixed(0)}g)',
        ),
        trailing: isPinned ? const Icon(Icons.push_pin, size: 16) : null,
      ),
    );
  }

  Widget _buildProductTile(NutritionProduct product) {
    final isPinned = _pinnedProducts.contains(product.barcode);
    return InkWell(
      onTap: () => _onProductSelected(product),
      onDoubleTap: () => _togglePinnedProduct(product.barcode),
      onLongPress: () => _deleteProduct(product),
      child: ListTile(
        leading: product.imageUrl != null
            ? Image.network(
                product.imageUrl!,
                width: 40,
                height: 40,
                errorBuilder: (_, __, ___) => const Icon(Icons.fastfood),
              )
            : const Icon(Icons.fastfood),
        title: Text(product.name),
        subtitle: Text('${product.calories.toStringAsFixed(0)} kcal / 100g'),
        trailing: isPinned ? const Icon(Icons.push_pin, size: 16) : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showRecipes = !widget.isSelectionMode;
    final pinnedProducts = _products
      .where((p) => _pinnedProducts.contains(p.barcode))
      .toList();
    final pinnedRecipes = showRecipes
      ? _recipes.where((r) => _pinnedRecipes.contains(r.id)).toList()
      : <NutritionRecipe>[];

    final recipes = _filteredRecipes;
    final products = _filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isSelectionMode ? 'Select Ingredient' : 'Add Food'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            tooltip: 'Scan Barcode',
            onPressed: () async {
              final barcode = await Navigator.of(context).push<String>(
                MaterialPageRoute(builder: (_) => const BarcodeScannerScreen()),
              );
              if (barcode != null && mounted) {
                await _handleBarcode(barcode);
              }
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              hintText: 'Search saved meals or ingredients',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
          if (_isLoading) const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: LinearProgressIndicator(),
          ),
          
          if (!widget.isSelectionMode)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton.icon(
                onPressed: _openManualMacroDialog,
                icon: const Icon(Icons.edit_note),
                label: const Text('Log Macros Manually'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
              ),
            ),

          const SizedBox(height: 12),
          _buildPinnedSection(pinnedRecipes, pinnedProducts),
          if (showRecipes)
            Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                initiallyExpanded: true,
                title: Row(
                  children: [
                    Expanded(
                      child: Text('Saved Meals (${recipes.length})'),
                    ),
                    IconButton(
                      onPressed: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const RecipeBuilderScreen()),
                        );
                        await _loadData();
                      },
                      icon: const Icon(Icons.add),
                      tooltip: 'Add Dish',
                    ),
                  ],
                ),
                children: [
                  if (recipes.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text('No saved meals yet.'),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: recipes.length,
                      itemBuilder: (context, index) =>
                          _buildRecipeTile(recipes[index]),
                    ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              shape: const Border(),
              collapsedShape: const Border(),
              initiallyExpanded: true,
              title: Row(
                children: [
                  Expanded(
                    child: Text('Saved Ingredients (${products.length})'),
                  ),
                  if (!widget.isSelectionMode)
                    IconButton(
                      onPressed: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const CreateProductScreen()),
                        );
                        await _loadData();
                      },
                      icon: const Icon(Icons.add),
                      tooltip: 'Add Ingredient',
                    ),
                ],
              ),
              children: [
                if (products.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text('No saved ingredients yet.'),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    itemBuilder: (context, index) =>
                        _buildProductTile(products[index]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipeLogDialog extends StatefulWidget {
  final NutritionRecipe recipe;
  final Map<NutritionProduct, double> initialIngredients;
  final Function(Map<NutritionProduct, double>) onLog;

  const _RecipeLogDialog({
    required this.recipe,
    required this.initialIngredients,
    required this.onLog,
  });

  @override
  State<_RecipeLogDialog> createState() => _RecipeLogDialogState();
}

class _RecipeLogDialogState extends State<_RecipeLogDialog> {
  late Map<NutritionProduct, double> _ingredients;
  final Map<String, TextEditingController> _controllers = {};
  double _scale = 1.0;

  @override
  void initState() {
    super.initState();
    _ingredients = Map.from(widget.initialIngredients);
    _ingredients.forEach((p, a) {
      _controllers[p.barcode] = TextEditingController(text: a.toStringAsFixed(0));
    });
  }

  @override
  void dispose() {
    _controllers.values.forEach((c) => c.dispose());
    super.dispose();
  }

  void _updateScale(double newScale) {
    setState(() {
      _scale = newScale;
      _ingredients.forEach((key, _) {
         final original = widget.initialIngredients[key]!;
         final scaled = original * _scale;
         _ingredients[key] = scaled;
         _controllers[key.barcode]!.text = scaled.toStringAsFixed(0);
      });
    });
  }

  void _updateIngredientAmount(NutritionProduct p, String val) {
    final amt = double.tryParse(val);
    if (amt != null) {
      _ingredients[p] = amt;
      setState(() {});
    }
  }

  double get _totalCals {
    double sum = 0;
    _ingredients.forEach((p, amount) {
       sum += p.calories * amount / 100.0;
    });
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Log ${widget.recipe.name}'),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Text('Scale: '),
                Expanded(
                  child: Slider(
                    value: _scale,
                    min: 0.1,
                    max: 3.0,
                    divisions: 29,
                    label: _scale.toStringAsFixed(1),
                    onChanged: _updateScale,
                  ),
                ),
                Text('${_scale.toStringAsFixed(1)}x'),
              ],
            ),
            const Divider(),
            Expanded(
              child: ListView(
                shrinkWrap: true,
                children: _ingredients.entries.map((e) {
                  final p = e.key;
                  final ctrl = _controllers[p.barcode]!;
                  return ListTile(
                    dense: true,
                    title: Text(p.name),
                    trailing: SizedBox(
                      width: 80,
                      child: TextField(
                        controller: ctrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(suffixText: 'g'),
                        onChanged: (val) => _updateIngredientAmount(p, val),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const Divider(),
            Text('Total Calories: ${_totalCals.toStringAsFixed(0)}'),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            widget.onLog(_ingredients);
            Navigator.pop(context);
          },
          child: const Text('Log Meal'),
        ),
      ],
    );
  }
}

class _ManualMacroDialog extends ConsumerStatefulWidget {
  const _ManualMacroDialog();

  @override
  ConsumerState<_ManualMacroDialog> createState() => _ManualMacroDialogState();
}

class _ManualMacroDialogState extends ConsumerState<_ManualMacroDialog> {
  final _pCtrl = TextEditingController();
  final _cCtrl = TextEditingController();
  final _fCtrl = TextEditingController();

  double get _cals {
    final p = double.tryParse(_pCtrl.text) ?? 0;
    final c = double.tryParse(_cCtrl.text) ?? 0;
    final f = double.tryParse(_fCtrl.text) ?? 0;
    return (p * 4) + (c * 4) + (f * 9);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Manual Macro Log'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _pCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Protein (g)', suffixText: '4 cal/g'),
            onChanged: (_) => setState((){}),
          ),
          TextField(
            controller: _cCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Carbs (g)', suffixText: '4 cal/g'),
            onChanged: (_) => setState((){}),
          ),
          TextField(
            controller: _fCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Fat (g)', suffixText: '9 cal/g'),
            onChanged: (_) => setState((){}),
          ),
          const SizedBox(height: 16),
          Text('Total Estimated Calories: ${_cals.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            final p = double.tryParse(_pCtrl.text) ?? 0;
            final c = double.tryParse(_cCtrl.text) ?? 0;
            final f = double.tryParse(_fCtrl.text) ?? 0;
            
            if (p == 0 && c == 0 && f == 0) return;

            final product = NutritionProduct(
              barcode: 'MANUAL_${DateTime.now().millisecondsSinceEpoch}',
              name: 'Manual Log',
              brand: 'Custom',
              calories: (p * 4) + (c * 4) + (f * 9),
              proteins: p,
              carbs: c,
              fats: f,
              fiber: 0,
              sodium: 0,
              sugars: 0,
              servingSize: 1, // Treat "1" as "1 serving"
              unit: 'serving',
            );

            final repo = ref.read(nutritionRepositoryProvider);
            // Save product first (required for referential integrity)
            await repo.saveProduct(product);
            // Log it
            await repo.logProduct(DateTime.now(), product, 1, 0); // MealType 0 default
            
            if (mounted) {
              Navigator.pop(context); // Close Dialog
              Navigator.pop(context); // Close Screen
            }
          },
          child: const Text('Log'),
        ),
      ],
    );
  }
}
