import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../../../../data/local/app_database.dart';
import '../../../../features/tasks/presentation/screens/tasks_screen.dart';
import '../providers/stats_providers.dart';
import '../providers/parameters_controller.dart';

class ParameterItem extends ConsumerStatefulWidget {
  final TrackedParameter parameter;

  const ParameterItem({super.key, required this.parameter});

  @override
  ConsumerState<ParameterItem> createState() => _ParameterItemState();
}

class _ParameterItemState extends ConsumerState<ParameterItem> {
  int _tapCount = 0;
  int _lastTapTime = 0;

  void _handleTripleTap() {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - _lastTapTime < 500) {
      _tapCount++;
    } else {
      _tapCount = 1;
    }
    _lastTapTime = now;

    if (_tapCount == 3) {
      _tapCount = 0;
      showDialog(
        context: context,
        builder: (_) => AddItemDialog(existingParameter: widget.parameter),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final entryAsync = ref.watch(parameterEntryProvider(widget.parameter.id));

    return GestureDetector(
      onTap: _handleTripleTap,
      behavior: HitTestBehavior.translucent,
      child: Card(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        surfaceTintColor: Colors.transparent,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.parameter.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              entryAsync.when(
                data: (entry) {
                  return _buildInput(context, ref, entry?.value);
                },
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('Error: $e'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(BuildContext context, WidgetRef ref, String? currentValue,) {
    switch (widget.parameter.type) {
  // 0=Number, 1=Text, 2=Scale (1-10), 3=Image
      case 0: // Number
        return TextFormField(
           initialValue: currentValue ?? '',
           keyboardType: const TextInputType.numberWithOptions(decimal: true),
           decoration: const InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.zero), hintText: 'Enter number'),
           onChanged: (val) {
             ref.read(parametersControllerProvider).updateEntry(widget.parameter.id, val);
           },
        );
      case 1: // Text
        return TextFormField(
           initialValue: currentValue ?? '',
           decoration: const InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.zero), hintText: 'Enter text'),
           onChanged: (val) {
             ref.read(parametersControllerProvider).updateEntry(widget.parameter.id, val);
           },
        );
      case 2: // Scale
        final double val = double.tryParse(currentValue ?? '5') ?? 5;
        return Row(
          children: [
            Text('${val.round()}'),
            Expanded(
              child: Slider(
                value: val,
                min: 1,
                max: 10,
                divisions: 9,
                label: val.round().toString(),
                activeColor: Color(widget.parameter.color),
                onChanged: (newVal) {
                  ref.read(parametersControllerProvider).updateEntry(widget.parameter.id, newVal.toString());
                },
              ),
            ),
          ],
        );
      case 3: // Image
        return Column(
          children: [
             if (currentValue != null && currentValue.isNotEmpty)
               Stack(
                 children: [
                   GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => Dialog(
                          backgroundColor: Colors.transparent,
                          child: InteractiveViewer(
                            child: Image.file(File(currentValue)),
                          ),
                        ),
                      );
                    },
                     child: ClipRRect(
                       borderRadius: BorderRadius.zero,
                       child: Image.file(File(currentValue), height: 200, width: double.infinity, fit: BoxFit.contain),
                     ),
                   ),
                   Positioned(
                     right: 8,
                     top: 8,
                     child: Container(
                       decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                       child: IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () => ref.read(parametersControllerProvider).updateEntry(widget.parameter.id, ''),
                       ),
                     ),
                   )
                 ],
               ),
             const SizedBox(height: 8),
             OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Color(widget.parameter.color)),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              ),
              
               onPressed: () async {
                  final picker = ImagePicker();
                  final XFile? image = await picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    // Copy to app documents to persist
                    final directory = await getApplicationDocumentsDirectory();
                    final String fileName = '${DateTime.now().millisecondsSinceEpoch}${p.extension(image.path)}';
                    final File newImage = await File(image.path).copy('${directory.path}/$fileName');
                    ref.read(parametersControllerProvider).updateEntry(widget.parameter.id, newImage.path);
                  }
               },
               icon: Icon(Icons.add_a_photo, color: Color(widget.parameter.color)),
               label: Text('Add Image', style: TextStyle(color: Color(widget.parameter.color)),),
             ),
          ],
        );
      default:
        return const Text('Unsupported type');
    }
  }
}
