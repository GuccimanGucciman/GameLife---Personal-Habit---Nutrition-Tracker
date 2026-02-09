import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

part 'app_database.g.dart';

class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  IntColumn get color => integer()();
  TextColumn get icon => text()();
  IntColumn get targetCount => integer().withDefault(const Constant(1))();
  // 0=Check/Counter, 1=Number, 2=Scale, 3=Text, 4=Image
  IntColumn get type => integer().withDefault(const Constant(0))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get specificDate => dateTime().nullable()();
}

class TrackedParameters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  // 0=Number, 1=Text, 2=Scale (1-10), 3=Image
  IntColumn get type => integer()(); 
  IntColumn get color => integer()();
}

class ParameterEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get parameterId => integer().references(TrackedParameters, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get date => dateTime()();
  TextColumn get value => text()(); // Stores number as string, image path, etc.
}

class TaskEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get taskId => integer().references(Tasks, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get date => dateTime()();
  TextColumn get value => text().nullable()();
  IntColumn get count => integer().withDefault(const Constant(0))();
  IntColumn get targetCount => integer().nullable()();
}

class NutritionProducts extends Table {
  TextColumn get barcode => text()(); // Primary Key
  TextColumn get name => text()();
  TextColumn get brand => text().nullable()();
  RealColumn get calories => real()();
  RealColumn get proteins => real()();
  RealColumn get carbs => real()();
  RealColumn get fats => real()();
  RealColumn get fiber => real().withDefault(const Constant(0.0))();
  RealColumn get sodium => real().withDefault(const Constant(0.0))();
  RealColumn get sugars => real().withDefault(const Constant(0.0))();
  RealColumn get servingSize => real().withDefault(const Constant(100.0))();
  TextColumn get unit => text().withDefault(const Constant('g'))(); // g or ml
  TextColumn get imageParams => text().nullable()(); // URL or local path
  DateTimeColumn get lastUpdated => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {barcode};
}

class NutritionRecipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get totalRawWeight => real()(); // Sum of ingredients
  DateTimeColumn get createdAt => dateTime()();
}

class NutritionRecipeIngredients extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get recipeId => integer().references(NutritionRecipes, #id, onDelete: KeyAction.cascade)();
  TextColumn get productBarcode => text().references(NutritionProducts, #barcode)();
  RealColumn get amount => real()(); // Grams of the ingredient
}

class NutritionLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  
  // Consumed item is either a product or a recipe
  TextColumn get productBarcode => text().nullable().references(NutritionProducts, #barcode)();
  IntColumn get recipeId => integer().nullable().references(NutritionRecipes, #id, onDelete: KeyAction.cascade)();
  
  RealColumn get amount => real()(); // Grams consumed
  // 0=Breakfast, 1=Lunch, 2=Dinner, 3=Snack
  IntColumn get mealType => integer().withDefault(const Constant(0))(); 
}

@DriftDatabase(tables: [
  Tasks, 
  TaskEntries, 
  TrackedParameters, 
  ParameterEntries,
  NutritionProducts,
  NutritionRecipes,
  NutritionRecipeIngredients,
  NutritionLogs,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  
  // For testing
  AppDatabase.connection(super.e);

  @override
  int get schemaVersion => 8;
  
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
       if (from < 2) {
         await m.createTable(trackedParameters);
         await m.createTable(parameterEntries);
       }
       if (from < 3) {
         await m.addColumn(taskEntries, taskEntries.targetCount);
       }
       if (from < 4) {
         await m.addColumn(tasks, tasks.specificDate);
       }
       if (from < 5) {
         await m.createTable(nutritionProducts);
         await m.createTable(nutritionRecipes);
         await m.createTable(nutritionRecipeIngredients);
         await m.createTable(nutritionLogs);
       }
       if (from < 7) {
         // Add new micronutrient columns
         await m.issueCustomQuery(
           'ALTER TABLE nutrition_products ADD COLUMN sodium REAL NOT NULL DEFAULT 0.0'
         );
         await m.issueCustomQuery(
           'ALTER TABLE nutrition_products ADD COLUMN sugars REAL NOT NULL DEFAULT 0.0'
         );
       }
       if (from < 8) {
          // Cooked weight removed from NutritionRecipes.
          // SQLite doesn't support DROP COLUMN easily, so we just ignore it.
       }
    },
  );

  Future<List<ParameterEntry>> getAllParameterEntries() => select(parameterEntries).get();

  Future updateParameterEntry(ParameterEntry entry) => update(parameterEntries).replace(entry);

  Future deleteParameterEntry(int id) => (delete(parameterEntries)..where((t) => t.id.equals(id))).go();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));

    // Also work around limitations on old Android versions
    if (Platform.isAndroid) {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    }

    final cachebase = (await getTemporaryDirectory()).path;
    // We can't access /tmp on Android, which sqlite3 would try by default.
    // Explicitly tell it about the correct temp directory.
    sqlite3.tempDirectory = cachebase;

    return NativeDatabase.createInBackground(file);
  });
}
