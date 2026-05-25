import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class SelectionCard extends StatelessWidget {
  final String label;
  final String icon;
  final String? description;
  final bool isSelected;
  final VoidCallback onTap;
  final bool compact;

  const SelectionCard({
    super.key,
    required this.label,
    required this.icon,
    this.description,
    required this.isSelected,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.all(compact ? AppSpacing.md : AppSpacing.lg),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.08)
              : (isDark ? AppColors.cardDark : AppColors.cardLight),
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: compact
            ? _CompactContent(
                icon: icon,
                label: label,
                description: description,
                isSelected: isSelected,
                theme: theme,
              )
            : _FullContent(
                icon: icon,
                label: label,
                description: description,
                isSelected: isSelected,
                theme: theme,
              ),
      ),
    );
  }
}

class _FullContent extends StatelessWidget {
  final String icon;
  final String label;
  final String? description;
  final bool isSelected;
  final ThemeData theme;

  const _FullContent({
    required this.icon,
    required this.label,
    this.description,
    required this.isSelected,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(icon, style: const TextStyle(fontSize: 40)),
          ),
          Text(
            label,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isSelected ? AppColors.primary : null,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          if (description != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                description!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondaryLight,
                ),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      );
}

class _CompactContent extends StatelessWidget {
  final String icon;
  final String label;
  final String? description;
  final bool isSelected;
  final ThemeData theme;

  const _CompactContent({
    required this.icon,
    required this.label,
    this.description,
    required this.isSelected,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Text(icon, style: const TextStyle(fontSize: 28)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: isSelected ? AppColors.primary : null,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (description != null)
                  Text(
                    description!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
              ],
            ),
          ),
          AnimatedOpacity(
            opacity: isSelected ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: const Icon(
              Icons.check_circle_rounded,
              color: AppColors.primary,
              size: 22,
            ),
          ),
        ],
      );
}
