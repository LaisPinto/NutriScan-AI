import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/localization/locale_keys.g.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/utils/enums.dart';
import '../onboarding_layout.dart';
import '../selection_card.dart';

class StepSex extends StatelessWidget {
  final Sex? selected;
  final ValueChanged<Sex> onChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const StepSex({
    super.key,
    required this.selected,
    required this.onChanged,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) => OnboardingLayout(
        title: LocaleKeys.onboarding_sex_title.tr(),
        subtitle: LocaleKeys.onboarding_sex_subtitle.tr(),
        currentStep: 1,
        totalSteps: 6,
        canAdvance: selected != null,
        onNext: onNext,
        onBack: onBack,
        content: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: AppSpacing.md),
                child: SelectionCard(
                  icon: '♂️',
                  label: LocaleKeys.onboarding_sex_male.tr(),
                  isSelected: selected == Sex.male,
                  onTap: () => onChanged(Sex.male),
                ),
              ),
            ),
            Expanded(
              child: SelectionCard(
                icon: '♀️',
                label: LocaleKeys.onboarding_sex_female.tr(),
                isSelected: selected == Sex.female,
                onTap: () => onChanged(Sex.female),
              ),
            ),
          ],
        ),
      );
}
