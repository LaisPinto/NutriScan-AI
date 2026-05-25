import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/localization/locale_keys.g.dart';
import '../onboarding_layout.dart';
import '../numeric_picker.dart';

class StepHeight extends StatelessWidget {
  final double heightCm;
  final ValueChanged<double> onChanged;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const StepHeight({
    super.key,
    required this.heightCm,
    required this.onChanged,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) => OnboardingLayout(
        title: LocaleKeys.onboarding_height_title.tr(),
        subtitle: LocaleKeys.onboarding_height_subtitle.tr(),
        currentStep: 4,
        totalSteps: 6,
        onNext: onNext,
        onBack: onBack,
        content: Center(
          child: NumericPicker(
            value: heightCm,
            min: 100,
            max: 250,
            unit: 'cm',
            onChanged: onChanged,
          ),
        ),
      );
}
