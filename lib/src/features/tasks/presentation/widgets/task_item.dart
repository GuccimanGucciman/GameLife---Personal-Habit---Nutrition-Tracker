import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import 'package:vibration/vibration.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../data/local/app_database.dart';
import '../providers/task_controller.dart';
import '../screens/tasks_screen.dart'; // For showDialog/EditDialog

const Map<String, IconData> kTaskIcons = {
  'star': Icons.star,
  'heart': Icons.favorite,
  'shield': Icons.shield,
  'bolt': Icons.bolt,
  'diamond': Icons.diamond,
  'book': Icons.book,
  'fitness': Icons.fitness_center,
  'code': Icons.code,
  'game': Icons.games,
  
  // New Icons
  'water': Icons.water_drop,
  'run': Icons.directions_run,
  'sleep': Icons.bed,
  'money': Icons.attach_money,
  'music': Icons.music_note,
  'photo': Icons.camera_alt,
  'brush': Icons.brush,
  'food': Icons.restaurant,
  'edit': Icons.edit,
  'map': Icons.map,
  'time': Icons.access_time,
  'lock': Icons.lock,
  'key': Icons.vpn_key,
  'walk': Icons.directions_walk,
  'tree': Icons.nature,
  'sun': Icons.wb_sunny,
  'trash': Icons.delete_outline,
  'skincare': Icons.face,
  'tooth': Icons.medical_information, // Special case for SVG icon
};

class TaskItem extends ConsumerStatefulWidget {
  final Task task;
  final String? progressString;
  final EdgeInsetsGeometry? margin;

  const TaskItem({
    super.key,
    required this.task,
    this.progressString,
    this.margin,
  });

  @override
  ConsumerState<TaskItem> createState() => _TaskItemState();
}
class _TaskItemState extends ConsumerState<TaskItem> {
late ConfettiController _confettiController;
  int _tapCount = 0;
  Timer? _tapTimer;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 1));
  }

  void _handleTap() {
    _tapCount++;
    if (_tapCount == 3) {
      _tapCount = 0;
      _tapTimer?.cancel();
      // Edit task
      showDialog(
        context: context,
        builder: (_) => AddItemDialog(existingTask: widget.task),
      );
    } else {
      _tapTimer?.cancel();
      _tapTimer = Timer(const Duration(milliseconds: 400), () {
        _tapCount = 0;
      });
    }
  }

  @override
  void dispose() {
    _tapTimer?.cancel();
    _confettiController.dispose();
    super.dispose();
  }

  void _playConfetti() {
    final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    
    final offset = renderBox.localToGlobal(Offset.zero);
    final center = offset + Offset(renderBox.size.width / 2, renderBox.size.height / 2);

    final overlay = Overlay.of(context);
    late OverlayEntry entry;
    
    entry = OverlayEntry(builder: (context) {
      return Positioned(
        left: center.dx,
        top: center.dy,
        child: ConfettiWidget(
          confettiController: _confettiController,
          blastDirectionality: BlastDirectionality.explosive,
          shouldLoop: false,
          colors: [
            Color(widget.task.color),
            Colors.white,
          ],
          numberOfParticles: 50, // Explosion
          minBlastForce: 10,
          maxBlastForce: 30, // High force for explosion
          minimumSize: const Size(2, 2), // Small
          maximumSize: const Size(6, 6), // Small
          gravity: 0.1, 
        ),
      );
    });

    overlay.insert(entry);
    _confettiController.play();

    Future.delayed(const Duration(seconds: 8), () {
      entry.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Parse completed indices
    final Set<int> completedIndices = (widget.progressString ?? '')
        .split(',')
        .where((e) => e.isNotEmpty)
        .map(int.tryParse)
        .whereType<int>()
        .toSet();

    final IconData iconData = kTaskIcons[widget.task.icon] ?? Icons.star;
    
    return Card(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      surfaceTintColor: Colors.transparent,
      elevation: 2,
      margin: widget.margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: _handleTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                   Container(
                     width: 48,
                     height: 48,
                     decoration: BoxDecoration(
                       color: Color(widget.task.color).withOpacity(0.2),
                       borderRadius: BorderRadius.zero,
                       shape: BoxShape.rectangle, // Pixel/Square look
                       border: Border.all(color: Color(widget.task.color), width: 2),
                     ),
                     child: widget.task.icon == 'tooth' 
                       ? Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: SvgPicture.asset(
                             'assets/icons/tooth.svg',
                             colorFilter: ColorFilter.mode(Color(widget.task.color), BlendMode.srcIn),
                           ),
                         )
                       : Icon(iconData, color: Color(widget.task.color)),
                   ),
                   const SizedBox(width: 16),
                   Expanded(
                     child: Text(
                       widget.task.title,
                       style: Theme.of(context).textTheme.titleMedium,
                     ),
                   ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(widget.task.targetCount, (index) {
                  final bool isLit = completedIndices.contains(index);
                  return GestureDetector(
                    onTap: () async {
                      HapticFeedback.mediumImpact();
                      
                      // Optimistic update logic for better UX
                      final bool willBeComplete = !isLit && completedIndices.length + 1 == widget.task.targetCount;
                      
                      if (willBeComplete) {
                        if (await Vibration.hasVibrator() ?? false) {
                          Vibration.vibrate(duration: 100);
                        }
                        _playConfetti();
                      }

                      ref.read(taskControllerProvider).toggleTaskCompletion(
                        widget.task, 
                        index, 
                        widget.progressString
                      );
                    },
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.zero,
                        // Lit = Task color, Unlit = Grey/Dark
                        color: isLit ? Color(widget.task.color) : Colors.black26, 
                        border: Border.all(
                          color: isLit ? Color(widget.task.color) : Colors.grey[700]!,
                          width: 2,
                        ),
                        boxShadow: isLit ? [
                          BoxShadow(
                            color: Color(widget.task.color).withOpacity(0.6),
                            blurRadius: 4,
                            spreadRadius: 1,
                          ) 
                        ] : null,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
