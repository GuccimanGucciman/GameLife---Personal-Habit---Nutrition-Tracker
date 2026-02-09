import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingsControllerProvider);
    final controller = ref.read(settingsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontFamily: 'Jersey10', fontSize: 28)),
      ),
      body: ListView(
        children: [
          _buildSectionHeader(context, 'Lock Screen Widget'),
          ListTile(
            title: const Text('Widget Shape'),
            subtitle: Text(_getShapeLabel(state.widgetShape)),
            trailing: DropdownButton<String>(
              value: state.widgetShape,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'heart', child: Text('Pixel Heart')),
                DropdownMenuItem(value: 'circle', child: Text('Classic Ring')),
                DropdownMenuItem(value: 'square', child: Text('Retro Square')),
                DropdownMenuItem(value: 'potion', child: Text('Health Potion')),
              ],
              onChanged: (v) {
                if (v != null) controller.setWidgetShape(v);
              },
            ),
          ),
          
          _buildSectionHeader(context, 'Home Layout'),
           SwitchListTile(
             title: const Text('Show Tasks First'),
             subtitle: const Text('Toggle to show Order of Tasks/Tracking'),
             value: state.sectionOrder == 'tasks_first',
             onChanged: (bool value) {
               controller.setSectionOrder(value ? 'tasks_first' : 'tracking_first');
             },
           ),

          _buildSectionHeader(context, 'Progress Logic'),
          RadioListTile<String>(
            title: const Text('Balanced (Default)'),
            subtitle: const Text('Tasks = 1/k, Tracking Block = 1/k. Best visuals.'),
            value: 'tracking_unit',
            groupValue: state.progressWeighting,
            onChanged: (v) => controller.setProgressWeighting(v!),
          ),
          RadioListTile<String>(
            title: const Text('Task Focus'),
            subtitle: const Text('Everything is equal (1 task = 1 tracker item).'),
            value: 'count_all',
            groupValue: state.progressWeighting,
            onChanged: (v) => controller.setProgressWeighting(v!),
          ),
          RadioListTile<String>(
            title: const Text('Weighted Items'),
            subtitle: const Text('Each iteration counts separately.'),
            value: 'balanced',
            groupValue: state.progressWeighting,
            onChanged: (v) => controller.setProgressWeighting(v!),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  String _getShapeLabel(String value) {
    switch(value) {
      case 'heart': return 'Pixel Heart';
      case 'circle': return 'Classic Ring';
      case 'square': return 'Retro Square';
      case 'potion': return 'Health Potion';
      default: return value;
    }
  }
}
