import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/settings_repository.dart';

class SettingsState {
  final String widgetShape;
  final String sectionOrder;
  final String progressWeighting;

  SettingsState({
    required this.widgetShape,
    required this.sectionOrder,
    required this.progressWeighting,
  });

  SettingsState copyWith({
    String? widgetShape,
    String? sectionOrder,
    String? progressWeighting,
  }) {
    return SettingsState(
      widgetShape: widgetShape ?? this.widgetShape,
      sectionOrder: sectionOrder ?? this.sectionOrder,
      progressWeighting: progressWeighting ?? this.progressWeighting,
    );
  }
}

class SettingsController extends StateNotifier<SettingsState> {
  final SettingsRepository _repository;

  SettingsController(this._repository)
      : super(SettingsState(
          widgetShape: _repository.getWidgetShape(),
          sectionOrder: _repository.getSectionOrder(),
          progressWeighting: _repository.getProgressWeighting(),
        ));

  Future<void> setWidgetShape(String value) async {
    await _repository.setWidgetShape(value);
    state = state.copyWith(widgetShape: value);
  }

  Future<void> setSectionOrder(String value) async {
    await _repository.setSectionOrder(value);
    state = state.copyWith(sectionOrder: value);
  }

  Future<void> setProgressWeighting(String value) async {
    await _repository.setProgressWeighting(value);
    state = state.copyWith(progressWeighting: value);
  }
}

final settingsControllerProvider = StateNotifierProvider<SettingsController, SettingsState>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return SettingsController(repo);
});
