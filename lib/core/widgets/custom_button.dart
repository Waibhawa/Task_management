import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/icon_constants.dart';

/// Primary Action Button (e.g., Edit Task)
class PrimaryActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isLoading;

  const PrimaryActionButton({
    Key? key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: isLoading
            ? SizedBox(
                width: ButtonStyles.primaryIconSize,
                height: ButtonStyles.primaryIconSize,
                child: const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(ButtonStyles.primaryTextColor),
                  strokeWidth: 2,
                ),
              )
            : Icon(icon, size: ButtonStyles.primaryIconSize),
        label: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: ButtonStyles.primaryBgColor,
          foregroundColor: ButtonStyles.primaryTextColor,
          padding: const EdgeInsets.symmetric(
            horizontal: ButtonStyles.primaryPaddingHorizontal,
            vertical: ButtonStyles.primaryPaddingVertical,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ButtonStyles.primaryBorderRadius),
          ),
        ),
      ),
    );
  }
}

/// Destructive Action Button (e.g., Delete Task)
class DestructiveActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isLoading;

  const DestructiveActionButton({
    Key? key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: isLoading
            ? SizedBox(
                width: ButtonStyles.destructiveIconSize,
                height: ButtonStyles.destructiveIconSize,
                child: const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(ButtonStyles.destructiveTextColor),
                  strokeWidth: 2,
                ),
              )
            : Icon(icon, size: ButtonStyles.destructiveIconSize),
        label: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: ButtonStyles.destructiveBgColor,
          foregroundColor: ButtonStyles.destructiveTextColor,
          padding: const EdgeInsets.symmetric(
            horizontal: ButtonStyles.destructivePaddingHorizontal,
            vertical: ButtonStyles.destructivePaddingVertical,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ButtonStyles.destructiveBorderRadius),
          ),
        ),
      ),
    );
  }
}

/// Secondary Button (e.g., Cancel in dialogs)
class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  const SecondaryButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: ButtonStyles.cancelPaddingHorizontal,
          vertical: ButtonStyles.cancelPaddingVertical,
        ),
        decoration: BoxDecoration(
          color: ButtonStyles.cancelBgColor,
          borderRadius: BorderRadius.circular(ButtonStyles.cancelBorderRadius),
          border: Border.all(
            color: ButtonStyles.cancelBorderColor,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: ButtonStyles.cancelTextColor,
          ),
        ),
      ),
    );
  }
}

/// Confirm Delete Button (for modal dialogs)
class ConfirmDeleteButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  const ConfirmDeleteButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: ButtonStyles.confirmDeletePaddingHorizontal,
          vertical: ButtonStyles.confirmDeletePaddingVertical,
        ),
        decoration: BoxDecoration(
          color: ButtonStyles.confirmDeleteBgColor,
          borderRadius: BorderRadius.circular(ButtonStyles.confirmDeleteBorderRadius),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Instrument Sans',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: ButtonStyles.confirmDeleteTextColor,
          ),
        ),
      ),
    );
  }
}
