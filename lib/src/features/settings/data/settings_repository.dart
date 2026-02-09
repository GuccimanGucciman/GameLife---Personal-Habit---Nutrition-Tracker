import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  final SharedPreferences _prefs;

  SettingsRepository(this._prefs);

  static const _keyShape = 'widget_shape';
  static const _keyOrder = 'section_order'; 
  static const _keyWeighting = 'progress_weighting';

  String getWidgetShape() => _prefs.getString(_keyShape) ?? 'heart';
  Future<void> setWidgetShape(String value) => _prefs.setString(_keyShape, value);

  // expanded_tasks_first, expanded_tracking_first
  String getSectionOrder() => _prefs.getString(_keyOrder) ?? 'tasks_first';
  Future<void> setSectionOrder(String value) => _prefs.setString(_keyOrder, value);

  // 'balanced' (1/k), 'tracking_unit' (tracking=1 task), 'count_all' (all checkmarks equal)
  String getProgressWeighting() => _prefs.getString(_keyWeighting) ?? 'tracking_unit'; // Default to current behavior
  Future<void> setProgressWeighting(String value) => _prefs.setString(_keyWeighting, value);
}

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  throw UnimplementedError();
});

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});
