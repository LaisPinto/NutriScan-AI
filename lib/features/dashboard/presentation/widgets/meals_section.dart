import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/enums.dart';
import '../../../dashboard/domain/entities/meal_entry_entity.dart';
import 'meal_item_card.dart';

class MealsSection extends StatelessWidget {
  final Map<MealType, List<MealEntryEntity>> mealsByType;
  final void Function(String mealId) onDelete;

  const MealsSection({
    super.key,
    required this.mealsByType,
    required this.onDelete,
  });

  static const _order = [
    MealType.breakfast,
    MealType.lunch,
    MealType.dinner,
    MealType.snack,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final presentTypes = _order.where((t) => mealsByType.containsKey(t)).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Text(
              LocaleKeys.dashboard_meals_title.tr(),
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          ...presentTypes.map((type) {
            final meals = mealsByType[type]!;
            final typeCalories = meals.fold(0.0, (s, m) => s + m.totalCalories);
            return _MealGroup(
              type: type,
              meals: meals,
              totalCalories: typeCalories,
              onDelete: onDelete,
            );
          }),
        ],
      ),
    );
  }
}

class _MealGroup extends StatelessWidget {
  final MealType type;
  final List<MealEntryEntity> meals;
  final double totalCalories;
  final void Function(String) onDelete;

  const _MealGroup({
    required this.type,
    required this.meals,
    required this.totalCalories,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: Text(type.icon, style: const TextStyle(fontSize: 18)),
                ),
                Text(
                  type.label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '${totalCalories.toStringAsFixed(0)} kcal',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          ...meals.map(
            (m) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: MealItemCard(
                meal: m,
                onDelete: () => onDelete(m.id),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
