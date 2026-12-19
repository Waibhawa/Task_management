import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';

class TaskDragDropZone extends StatefulWidget {
  final Function(String taskId) onTaskDropped;

  const TaskDragDropZone({
    Key? key,
    required this.onTaskDropped,
  }) : super(key: key);

  @override
  State<TaskDragDropZone> createState() => _TaskDragDropZoneState();
}

class _TaskDragDropZoneState extends State<TaskDragDropZone>
    with SingleTickerProviderStateMixin {
  bool _isActive = false;
  bool _showCompletionMessage = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppDurations.normal,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showCompletionFeedback() {
    setState(() {
      _showCompletionMessage = true;
    });
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _showCompletionMessage = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DragTarget<String>(
      onWillAcceptWithDetails: (details) {
        setState(() {
          _isActive = true;
        });
        _animationController.forward();
        return true;
      },
      onLeave: (data) {
        setState(() {
          _isActive = false;
        });
        _animationController.reverse();
      },
      onAcceptWithDetails: (details) {
        setState(() {
          _isActive = false;
        });
        _animationController.reverse();
        widget.onTaskDropped(details.data);
        _showCompletionFeedback();
      },
      builder: (context, candidateData, rejectedData) {
        return AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            final animValue = _animationController.value;
            final backgroundColor = Color.lerp(
              LightColors.secondaryContainer.withValues(alpha: 0.5),
              LightColors.secondary,
              animValue,
            )!;
            final textColor = Color.lerp(
              const Color(0xFF25005A),
              LightColors.onSecondary,
              animValue,
            )!;

            return CustomPaint(
              painter: _DashedBorderPainter(
                color: LightColors.secondary,
                strokeWidth: 2,
                dashWidth: 8,
                dashSpace: 4,
                radius: AppRadius.md,
              ),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.task_alt,
                      size: 20,
                      color: textColor,
                    ),
                    SizedBox(width: AppSpacing.sm),
                    Text(
                      _showCompletionMessage
                          ? TextStrings.taskMarkedCompleted
                          : _isActive
                              ? TextStrings.releaseToMarkCompleted
                              : TextStrings.dragTaskToComplete,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Custom Painter for Dashed Border
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;
  final double radius;

  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashSpace,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path();
    final borderRadius = Radius.circular(radius);

    // Create rounded rectangle path
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(strokeWidth / 2, strokeWidth / 2,
            size.width - strokeWidth, size.height - strokeWidth),
        borderRadius,
      ),
    );

    // Draw dashed path
    _drawDashedPath(canvas, path, paint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    final metrics = path.computeMetrics();
    for (var metric in metrics) {
      var distance = 0.0;
      while (distance < metric.length) {
        final extractPath =
            metric.extractPath(distance, distance + dashWidth);
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashSpace != dashSpace ||
        oldDelegate.radius != radius;
  }
}
