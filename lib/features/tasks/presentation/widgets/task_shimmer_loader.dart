import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';

/// Shimmer loading effect for task cards
class TaskShimmerLoader extends StatelessWidget {
  final int itemCount;

  const TaskShimmerLoader({
    Key? key,
    this.itemCount = 3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.lg),
          child: Shimmer.fromColors(
            baseColor: LightColors.surfaceContainerLowest,
            highlightColor: LightColors.surfaceContainerLow,
            child: Container(
              height: 120,
              decoration: BoxDecoration(
                color: LightColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Shimmer loading effect for stat cards
class StatCardShimmerLoader extends StatelessWidget {
  const StatCardShimmerLoader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          3,
          (index) => Expanded(
            child: Shimmer.fromColors(
              baseColor: LightColors.surfaceContainerLowest,
              highlightColor: LightColors.surfaceContainerLow,
              child: Container(
                height: 70,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: LightColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
