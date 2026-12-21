import 'package:flutter/material.dart';
import 'package:taskmanagement/core/constants/color_constants.dart';
import 'package:taskmanagement/core/constants/text_constants.dart';
import 'package:taskmanagement/core/constants/app_constants.dart';
import 'package:taskmanagement/core/router/router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
    _startSplashSequence();
  }

  void _setupAnimation() {
    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 0.75).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  void _startSplashSequence() {
    // Navigate to task list after 3.5 seconds
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        AppRouter.navigateToTaskList(context);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.section,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Section — App Title Header
              _buildTopSection(),

              // Center Section — Brand Emblem, Name & Feature Highlights
              _buildCenterSection(),

              // Bottom Section — Progress Bar & Version Footer
              _buildBottomSection(),
            ],
          ),
        ),
      ),
    );
  }

  /// Top Section — App Title Header
  Widget _buildTopSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          TextStrings.appName,
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineLarge.copyWith(
            color: LightColors.onBackground,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Text(
          'App',
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineLarge.copyWith(
            color: LightColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  /// Center Section — Brand Emblem, Name & Feature Highlights
  Widget _buildCenterSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // A. Layered Brand Emblem
        _buildBrandEmblem(),

        SizedBox(height: AppSpacing.xl),

        // B. App Name & Tagline
        _buildNameAndTagline(),

        SizedBox(height: AppSpacing.sm),

        // C. 3-Column Feature Highlights Strip
        _buildFeatureHighlights(),
      ],
    );
  }

  /// Brand Emblem with logo image
  Widget _buildBrandEmblem() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer Halo Box (112px × 112px)
        Container(
          width: 112,
          height: 112,
          decoration: BoxDecoration(
            color: LightColors.primaryContainer,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: LightColors.outlineVariant,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            // Inner Image Box (80px × 80px) with logo
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: LightColors.primary,
                borderRadius: BorderRadius.circular(AppRadius.md),
                boxShadow: [
                  BoxShadow(
                    color: LightColors.primary.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: Image.asset(
                  'assets/images/logo.jpeg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback icon if image fails to load
                    debugPrint('Image.asset error: $error');
                    return const Center(
                      child: Icon(
                        Icons.task_alt,
                        size: 42,
                        color: LightColors.onPrimary,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),

        // Floating Corner Badge (36px × 36px circle)
        Positioned(
          bottom: -8,
          right: -8,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: LightColors.secondary,
              border: Border.all(
                color: LightColors.onPrimary,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: LightColors.secondary.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.bolt,
                size: 18,
                color: LightColors.onPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// App Name & Tagline
  Widget _buildNameAndTagline() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          TextStrings.appTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.displayLargeMobile.copyWith(
            color: LightColors.onBackground,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        SizedBox(
          width: 260,
          child: Text(
            TextStrings.appTagline,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              color: LightColors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  /// 3-Column Feature Highlights Strip
  Widget _buildFeatureHighlights() {
    final features = [
      {'icon': Icons.flag, 'label': TextStrings.splashFeaturePrioritize, 'color': LightColors.primary},
      {'icon': Icons.pan_tool, 'label': TextStrings.splashFeatureDragDone, 'color': LightColors.secondary},
      {'icon': Icons.offline_pin, 'label': TextStrings.splashFeatureOffline, 'color': LightColors.primary},
    ];

    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          features.length,
          (index) {
            final feature = features[index];
            return Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                padding: EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: LightColors.surfaceContainerLowest,
                  border: Border.all(
                    color: LightColors.outlineVariant,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      feature['icon'] as IconData,
                      size: 20,
                      color: feature['color'] as Color,
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      feature['label'] as String,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: LightColors.onBackground,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Bottom Section — Progress Bar & Version Footer
  Widget _buildBottomSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Progress Bar
        Center(
          child: SizedBox(
            width: 160,
            height: 6,
            child: Stack(
              children: [
                // Progress Track (background)
                Container(
                  decoration: BoxDecoration(
                    color: LightColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
                // Progress Fill (animated)
                AnimatedBuilder(
                  animation: _progressAnimation,
                  builder: (context, child) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 160 * _progressAnimation.value,
                        height: 6,
                        decoration: BoxDecoration(
                          color: LightColors.primary,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: AppSpacing.md),

        // Version Footer Text
        Text(
          TextStrings.splashVersionInfo,
          textAlign: TextAlign.center,
          style: AppTextStyles.labelSmall.copyWith(
            color: LightColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
