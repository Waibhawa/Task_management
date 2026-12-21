import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';

/// Reusable Stat Card Widget
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const StatCard({
    Key? key,
    required this.label,
    required this.value,
    required this.valueColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.getCardColor(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.getBorderColor(context),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                fontFamily: 'Space Grotesk',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: valueColor,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Instrument Sans',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.getLabelColor(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Search Bar Widget
class TaskSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const TaskSearchBar({
    Key? key,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.getCardColor(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.getBorderColor(context),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.search,
              size: 20,
              color: AppColors.getLabelColor(context),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                onChanged: onChanged,
                decoration: InputDecoration(
                  hintText: 'Search tasks by title...',
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  hintStyle: TextStyle(
                    fontFamily: 'Instrument Sans',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.getLabelColor(context),
                  ),
                ),
                style: TextStyle(
                  fontFamily: 'Instrument Sans',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.getOnBackgroundColor(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable Status Filter Pill
class StatusFilterPill extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const StatusFilterPill({
    Key? key,
    required this.label,
    required this.isActive,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: isActive ? AppColors.getPrimaryColor(context) : AppColors.getCardColor(context),
          borderRadius: BorderRadius.circular(9999),
          border: isActive
              ? null
              : Border.all(
                  color: AppColors.getBorderColor(context),
                  width: 1,
                ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isActive
                ? (Theme.of(context).brightness == Brightness.dark
                    ? DarkColors.onPrimary
                    : LightColors.onPrimary)
                : AppColors.getLabelColor(context),
          ),
        ),
      ),
    );
  }
}

/// Reusable Priority Filter Pill
class PriorityFilterPill extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final Color? customColor;

  const PriorityFilterPill({
    Key? key,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.customColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pillColor = customColor ?? AppColors.getPrimaryColor(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: isActive ? pillColor.withValues(alpha: 0.2) : AppColors.getCardColor(context),
          borderRadius: BorderRadius.circular(9999),
          border: isActive
              ? Border.all(color: pillColor, width: 1)
              : Border.all(color: AppColors.getBorderColor(context), width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isActive ? pillColor : AppColors.getLabelColor(context),
          ),
        ),
      ),
    );
  }
}

/// Reusable Completed Stat Card with Drag Target and Dotted Border
class CompletedStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final bool isDragging;
  final Function(String) onTaskDropped;

  const CompletedStatCard({
    Key? key,
    required this.label,
    required this.value,
    required this.valueColor,
    required this.isDragging,
    required this.onTaskDropped,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final completedBgColor = valueColor.withValues(alpha: 0.1);

    return Expanded(
      child: DragTarget<String>(
        onWillAcceptWithDetails: (details) {
          return true;
        },
        onAcceptWithDetails: (details) {
          onTaskDropped(details.data);
        },
        builder: (context, candidateData, rejectedData) {
          // Show "Drop here" when dragging any card OR hovering over this target
          final isActive = isDragging || candidateData.isNotEmpty;

          return CustomPaint(
            painter: _DashedBorderPainter(
              color: valueColor,
              strokeWidth: 2,
              dashWidth: 6,
              dashSpace: 4,
              radius: 16,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: BoxDecoration(
                color: isActive ? completedBgColor : completedBgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isActive)
                    Text(
                      'Drop here',
                      style: TextStyle(
                        fontFamily: 'Instrument Sans',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: valueColor,
                      ),
                    )
                  else ...[
                    Text(
                      value,
                      style: TextStyle(
                        fontFamily: 'Space Grotesk',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: valueColor,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'Instrument Sans',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: valueColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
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

    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(strokeWidth / 2, strokeWidth / 2,
            size.width - strokeWidth, size.height - strokeWidth),
        borderRadius,
      ),
    );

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

/// Reusable Header with Sort and Dark Mode Button
class PageHeader extends StatelessWidget {
  final String title;
  final String sortBy;
  final bool isDarkMode;
  final VoidCallback onSortTap;
  final VoidCallback onThemeToggleTap;

  const PageHeader({
    Key? key,
    required this.title,
    required this.sortBy,
    required this.isDarkMode,
    required this.onSortTap,
    required this.onThemeToggleTap,
  }) : super(key: key);

  String _getFormattedDate() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];
    final monthStr = months[now.month - 1];
    final dayOfWeek = ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'][now.weekday % 7];
    return '$dayOfWeek, $monthStr $day';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left Column - Date Eyebrow & Title
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getFormattedDate(),
                style: TextStyle(
                  fontFamily: 'Instrument Sans',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  height: 14 / 12,
                  letterSpacing: 0.3,
                  color: AppColors.getLabelColor(context),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'Space Grotesk',
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  height: 34 / 28,
                  letterSpacing: -0.3,
                  color: AppColors.getOnBackgroundColor(context),
                ),
              ),
            ],
          ),
          // Right Column - Sort Chip & Dark Mode Button
          Row(
            children: [
              // Sort Chip
              GestureDetector(
                onTap: onSortTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.getCardColor(context),
                    borderRadius: BorderRadius.circular(9999),
                    border: Border.all(
                      color: AppColors.getBorderColor(context),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.swap_vert,
                        size: 16,
                        color: AppColors.getPrimaryColor(context),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        sortBy,
                        style: TextStyle(
                          fontFamily: 'Instrument Sans',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.getOnBackgroundColor(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Dark Mode Button
              GestureDetector(
                onTap: onThemeToggleTap,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.getCardColor(context),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.getBorderColor(context),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                    size: 18,
                    color: isDarkMode ? AppColors.getPrimaryColor(context) : AppColors.getLabelColor(context),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
