import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/enums.dart';
import '../cubits/history_state.dart';

class HistoryDayCard extends StatefulWidget {
  final DayHistory day;

  const HistoryDayCard({
    super.key,
    required this.day,
  });

  @override
  State<HistoryDayCard> createState() => _HistoryDayCardState();
}

class _HistoryDayCardState extends State<HistoryDayCard> {
  bool _expanded = false;

  String _formatDate(BuildContext context, DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(date.year, date.month, date.day);
    if (d == today) return LocaleKeys.history_card_today.tr();
    if (d == today.subtract(const Duration(days: 1))) {
      return LocaleKeys.history_card_yesterday.tr();
    }
    final formatter = DateFormat(
      LocaleKeys.history_card_date_format.tr(),
      context.locale.toString(),
    );
    final raw = formatter.format(date);
    return raw[0].toUpperCase() + raw.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final day = widget.day;
    final isOver = day.totalCalories > day.calorieGoal;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _formatDate(context, day.date),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                LocaleKeys.history_card_meal_count.plural(
                                  day.meals.length,
                                ),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.sm),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${day.totalCalories} kcal',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: isOver
                                      ? AppColors.error
                                      : AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                LocaleKeys.history_card_of_goal.tr(
                                  namedArgs: {'goal': '${day.calorieGoal}'},
                                ),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondaryLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AnimatedRotation(
                          turns: _expanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 250),
                          child: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: day.progress,
                        minHeight: 6,
                        backgroundColor: isDark
                            ? AppColors.dividerDark
                            : AppColors.shimmerBase,
                        valueColor: AlwaysStoppedAnimation(
                          isOver ? AppColors.error : AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.sm),
                        child: _MacroPill(
                          LocaleKeys.common_macro_protein_abbr.tr(),
                          '${day.totalProtein.toStringAsFixed(0)}g',
                          AppColors.protein,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.sm),
                        child: _MacroPill(
                          LocaleKeys.common_macro_carbs_abbr.tr(),
                          '${day.totalCarbs.toStringAsFixed(0)}g',
                          AppColors.carbs,
                        ),
                      ),
                      _MacroPill(
                        LocaleKeys.common_macro_fat_abbr.tr(),
                        '${day.totalFat.toStringAsFixed(0)}g',
                        AppColors.fat,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: _expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Column(
                children: [
                  Divider(
                    height: 1,
                    color: isDark ? AppColors.dividerDark : AppColors.divider,
                  ),
                  ...day.meals.map(
                    (meal) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.only(right: AppSpacing.sm),
                            child: Text(meal.mealType.icon,
                                style: const TextStyle(fontSize: 16)),
                          ),
                          Expanded(
                            child: Text(
                              meal.food.name,
                              style: theme.textTheme.bodyMedium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '${meal.totalCalories.toStringAsFixed(0)} kcal',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroPill extends StatelessWidget {
  final String prefix;
  final String value;
  final Color color;
  const _MacroPill(this.prefix, this.value, this.color);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          '$prefix $value',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      );
}
