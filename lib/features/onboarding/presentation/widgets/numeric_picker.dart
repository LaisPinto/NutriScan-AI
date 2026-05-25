import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class NumericPicker extends StatelessWidget {
  final double value;
  final double min;
  final double max;
  final double step;
  final int decimals;
  final String unit;
  final ValueChanged<double> onChanged;

  const NumericPicker({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    this.step = 1.0,
    this.decimals = 0,
    required this.unit,
    required this.onChanged,
  });

  String get _displayValue =>
      decimals > 0 ? value.toStringAsFixed(decimals) : value.toInt().toString();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.xl),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: Text(
                  _displayValue,
                  style: theme.textTheme.displayMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  unit,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.shimmerBase,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.12),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 14),
              trackHeight: 6,
            ),
            child: Slider.adaptive(
              value: value.clamp(min, max),
              min: min,
              max: max,
              onChanged: (v) {
                final snapped = (v / step).round() * step;
                onChanged(snapped.clamp(min, max));
                HapticFeedback.selectionClick();
              },
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.xl),
              child: _StepButton(
                icon: Icons.remove,
                onTap: value > min
                    ? () {
                        HapticFeedback.lightImpact();
                        onChanged((value - step).clamp(min, max));
                      }
                    : null,
              ),
            ),
            _StepButton(
              icon: Icons.add,
              onTap: value < max
                  ? () {
                      HapticFeedback.lightImpact();
                      onChanged((value + step).clamp(min, max));
                    }
                  : null,
            ),
          ],
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _StepButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: onTap != null
                ? AppColors.primary.withValues(alpha: 0.1)
                : AppColors.shimmerBase,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: onTap != null
                ? AppColors.primary
                : AppColors.textSecondaryLight,
            size: 26,
          ),
        ),
      );
}
