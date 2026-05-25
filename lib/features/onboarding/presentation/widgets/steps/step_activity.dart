import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/localization/locale_keys.g.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/enums.dart';
import '../onboarding_layout.dart';
import '../selection_card.dart';

class StepActivity extends StatelessWidget {
  final ActivityLevel? selected;
  final ValueChanged<ActivityLevel> onChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final bool isLoading;

  const StepActivity({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.onNext,
    required this.onBack,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final options = [
      (
        level: ActivityLevel.sedentary,
        icon: '🛋️',
        desc: LocaleKeys.onboarding_activity_sedentary_desc.tr(),
      ),
      (
        level: ActivityLevel.light,
        icon: '🚶',
        desc: LocaleKeys.onboarding_activity_light_desc.tr(),
      ),
      (
        level: ActivityLevel.moderate,
        icon: '🏃',
        desc: LocaleKeys.onboarding_activity_moderate_desc.tr(),
      ),
      (
        level: ActivityLevel.active,
        icon: '🏋️',
        desc: LocaleKeys.onboarding_activity_active_desc.tr(),
      ),
      (
        level: ActivityLevel.veryActive,
        icon: '🔥',
        desc: LocaleKeys.onboarding_activity_very_active_desc.tr(),
      ),
    ];

    return OnboardingLayout(
      title: LocaleKeys.onboarding_activity_title.tr(),
      subtitle: LocaleKeys.onboarding_activity_subtitle.tr(),
      currentStep: 6,
      totalSteps: 6,
      canAdvance: selected != null,
      onNext: onNext,
      onBack: onBack,
      nextLabel: LocaleKeys.onboarding_activity_btn_calculate.tr(),
      isLoading: isLoading,
      content: SingleChildScrollView(
        child: Column(
          children: options
              .map((o) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: SelectionCard(
                      icon: o.icon,
                      label: o.level.label,
                      description: o.desc,
                      isSelected: selected == o.level,
                      onTap: () => onChanged(o.level),
                      compact: true,
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
