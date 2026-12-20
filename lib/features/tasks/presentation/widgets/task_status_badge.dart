import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/features/tasks/domain/entities/task.dart';

class TaskStatusBadge extends StatelessWidget {
  final TaskStatusEntity status;
  final bool isOverdue;

  const TaskStatusBadge({
    Key? key,
    required this.status,
    this.isOverdue = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isOverdue && status == TaskStatusEntity.pending) {
      return _buildOverdueBadge();
    }

    return status == TaskStatusEntity.pending
        ? _buildPendingBadge()
        : _buildCompletedBadge();
  }

  Widget _buildPendingBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE2DFFF),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.pending_actions,
            size: 16,
            color: Color(0xFF0F0069),
          ),
          const SizedBox(width: 4),
          const Text(
            'Pending',
            style: TextStyle(
              fontFamily: 'Instrument Sans',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0F0069),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFCCFBF1),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.check_circle,
            size: 16,
            color: Color(0xFF134E4A),
          ),
          const SizedBox(width: 4),
          const Text(
            'Completed',
            style: TextStyle(
              fontFamily: 'Instrument Sans',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF134E4A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverdueBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFFDAD6),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.schedule,
            size: 16,
            color: Color(0xFF93000A),
          ),
          const SizedBox(width: 4),
          const Text(
            'Overdue',
            style: TextStyle(
              fontFamily: 'Instrument Sans',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF93000A),
            ),
          ),
        ],
      ),
    );
  }
}
