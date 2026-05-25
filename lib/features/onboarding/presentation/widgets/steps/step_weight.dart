import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/localization/locale_keys.g.dart';
import '../onboarding_layout.dart';
import '../numeric_picker.dart';

class StepWeight extends StatelessWidget {
  final double weightKg;
  final ValueChanged<double> onChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const StepWeight({
    super.key,
    required this.weightKg,
    required this.onChanged,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) => OnboardingLayout(
        title: LocaleKeys.onboarding_weight_title.tr(),
        subtitle: LocaleKeys.onboarding_weight_subtitle.tr(),
        currentStep: 3,
        totalSteps: 6,
        onNext: onNext,
        onBack: onBack,
        content: Center(
          child: NumericPicker(
            value: weightKg,
            min: 30,
            max: 250,
            step: 0.5,
            decimals: 1,
            unit: 'kg',
            onChanged: onChanged,
          ),
        ),
      );
}
