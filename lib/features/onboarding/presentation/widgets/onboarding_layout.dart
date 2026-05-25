import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class OnboardingLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget content;
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final bool canAdvance;
  final String? nextLabel;
  final int currentStep;
  final int totalSteps;
  final bool isLoading;

  const OnboardingLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.content,
    this.onNext,
    this.onBack,
    this.canAdvance = true,
    this.nextLabel,
    required this.currentStep,
    required this.totalSteps,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.lg,
                bottom: AppSpacing.xl,
              ),
              child:
                  _ProgressIndicator(current: currentStep, total: totalSteps),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(title, style: theme.textTheme.headlineMedium),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: Text(
                subtitle,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondaryLight,
                ),
              ),
            ),
            Expanded(child: content),
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.md,
                bottom: AppSpacing.lg,
              ),
              child: _BottomActions(
                onNext: canAdvance && !isLoading ? onNext : null,
                onBack: currentStep > 0 ? onBack : null,
                nextLabel: nextLabel,
                isLoading: isLoading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressIndicator extends StatelessWidget {
  final int current;
  final int total;

  const _ProgressIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) => Row(
        children: List.generate(total, (i) {
          final isActive = i <= current - 1;
          final isCurrent = i == current - 1;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.only(right: i < total - 1 ? 6 : 0),
              height: 4,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.shimmerBase,
                borderRadius: BorderRadius.circular(2),
                boxShadow: isCurrent
                    ? [
                        BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.4),
                            blurRadius: 6)
                      ]
                    : null,
              ),
            ),
          );
        }),
      );
}

class _BottomActions extends StatelessWidget {
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final String? nextLabel;
  final bool isLoading;

  const _BottomActions({
    this.onNext,
    this.onBack,
    this.nextLabel,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) => Row(
        children: [
          if (onBack != null) ...[
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: SizedBox(
                height: 56,
                width: 56,
                child: OutlinedButton(
                  onPressed: onBack,
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppSpacing.buttonRadius),
                    ),
                  ),
                  child: const Icon(Icons.arrow_back_rounded),
                ),
              ),
            ),
          ],
          Expanded(
            child: SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: onNext,
                child: isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator.adaptive(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation(Colors.white),
                        ),
                      )
                    : Text(
                        nextLabel ??
                            LocaleKeys.onboarding_common_btn_continue.tr(),
                      ),
              ),
            ),
          ),
        ],
      );
}
