import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/localization/locale_keys.g.dart';
import '../onboarding_layout.dart';
import '../numeric_picker.dart';

class StepAge extends StatelessWidget {
  final int age;
  final ValueChanged<int> onChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const StepAge({
    super.key,
    required this.age,
    required this.onChanged,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) => OnboardingLayout(
        title: LocaleKeys.onboarding_age_title.tr(),
        subtitle: LocaleKeys.onboarding_age_subtitle.tr(),
        currentStep: 2,
        totalSteps: 6,
        onNext: onNext,
        onBack: onBack,
        content: Center(
          child: NumericPicker(
            value: age.toDouble(),
            min: 10,
            max: 100,
            unit: LocaleKeys.onboarding_age_unit.tr(),
            onChanged: (v) => onChanged(v.toInt()),
          ),
        ),
      );
}
