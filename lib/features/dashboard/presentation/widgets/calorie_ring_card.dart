import 'package:easy_localization/easy_localization.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class CalorieRingCard extends StatelessWidget {
  final int consumed;
  final int goal;
  final double protein;
  final double carbs;
  final double fat;

  const CalorieRingCard({
    super.key,
    required this.consumed,
    required this.goal,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  int get remaining => (goal - consumed).clamp(0, goal);
  bool get isOver => consumed > goal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xl,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.06),
            blurRadius: AppSpacing.cardShadowBlur,
            offset: const Offset(0, AppSpacing.cardShadowOffset),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              LocaleKeys.dashboard_ring_title.tr(),
              style: theme.textTheme.titleSmall?.copyWith(
                color: AppColors.textSecondaryLight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.md),
                child: SizedBox(
                  width: 160,
                  height: 160,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          startDegreeOffset: -90,
                          sectionsSpace: 3,
                          centerSpaceRadius: 58,
                          sections: [
                            PieChartSectionData(
                              value: consumed > 0 ? consumed.toDouble() : 0.001,
                              color: isOver ? AppColors.error : AppColors.primary,
                              radius: 22,
                              title: '',
                            ),
                            PieChartSectionData(
                              value: remaining > 0 ? remaining.toDouble() : 0.001,
                              color: isDark
                                  ? AppColors.dividerDark
                                  : AppColors.shimmerBase,
                              radius: 22,
                              title: '',
                            ),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$consumed',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: isOver ? AppColors.error : AppColors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'kcal',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _InfoRow(
                        label: LocaleKeys.dashboard_ring_label_goal.tr(),
                        value: '$goal kcal',
                        color: AppColors.textSecondaryLight,
                        theme: theme,
                      ),
                    ),
                    _InfoRow(
                      label: isOver
                          ? LocaleKeys.dashboard_ring_label_exceeded.tr()
                          : LocaleKeys.dashboard_ring_label_remaining.tr(),
                      value: '${isOver ? consumed - goal : remaining} kcal',
                      color: isOver ? AppColors.error : AppColors.success,
                      theme: theme,
                    ),
                    const Divider(height: AppSpacing.lg),
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: _MacroRow(
                        label: LocaleKeys.dashboard_ring_label_protein.tr(),
                        value: protein,
                        color: AppColors.protein,
                        theme: theme,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: _MacroRow(
                        label: LocaleKeys.dashboard_ring_label_carb.tr(),
                        value: carbs,
                        color: AppColors.carbs,
                        theme: theme,
                      ),
                    ),
                    _MacroRow(
                      label: LocaleKeys.dashboard_ring_label_fat.tr(),
                      value: fat,
                      color: AppColors.fat,
                      theme: theme,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final ThemeData theme;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.color,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondaryLight,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: theme.textTheme.labelMedium?.copyWith(color: color),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      );
}

class _MacroRow extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  final ThemeData theme;

  const _MacroRow({
    required this.label,
    required this.value,
    required this.color,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondaryLight,
            ),
          ),
          const Spacer(),
          Text(
            '${value.toStringAsFixed(1)}g',
            style: theme.textTheme.labelSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      );
}
