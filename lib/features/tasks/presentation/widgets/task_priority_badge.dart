import 'package:flutter/material.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';

class TaskPriorityBadge extends StatelessWidget {
  final TaskPriorityEntity priority;

  const TaskPriorityBadge({
    Key? key,
    required this.priority,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final (backgroundColor, textColor, label) = _getBadgeColors();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Instrument Sans',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  (Color, Color, String) _getBadgeColors() {
    switch (priority) {
      case TaskPriorityEntity.high:
        return (const Color(0xFFEADDFF), const Color(0xFF25005A), 'High Priority');
      case TaskPriorityEntity.medium:
        return (const Color(0xFFFEF3C7), const Color(0xFF78350F), 'Medium Priority');
      case TaskPriorityEntity.low:
        return (const Color(0xFFCCFBF1), const Color(0xFF134E4A), 'Low Priority');
    }
  }
}
