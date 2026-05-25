import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/localization/locale_keys.g.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/enums.dart';
import '../onboarding_layout.dart';
import '../selection_card.dart';

class StepGoal extends StatelessWidget {
  final Goal? selected;
  final ValueChanged<Goal> onChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const StepGoal({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final options = [
      (
        goal: Goal.loseWeight,
        icon: '🔥',
        desc: LocaleKeys.onboarding_goal_lose_weight_desc.tr()
      ),
      (
        goal: Goal.maintain,
        icon: '⚖️',
        desc: LocaleKeys.onboarding_goal_maintain_desc.tr()
      ),
      (
        goal: Goal.gainMuscle,
        icon: '💪',
        desc: LocaleKeys.onboarding_goal_gain_muscle_desc.tr()
      ),
    ];

    return OnboardingLayout(
      title: LocaleKeys.onboarding_goal_title.tr(),
      subtitle: LocaleKeys.onboarding_goal_subtitle.tr(),
      currentStep: 5,
      totalSteps: 6,
      canAdvance: selected != null,
      onNext: onNext,
      onBack: onBack,
      content: Column(
        children: options
            .map((o) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: SelectionCard(
                    icon: o.icon,
                    label: o.goal.label,
                    description: o.desc,
                    isSelected: selected == o.goal,
                    onTap: () => onChanged(o.goal),
                    compact: true,
                  ),
                ))
            .toList(),
      ),
    );
  }
}
