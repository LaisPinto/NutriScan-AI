import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/enums.dart';
import '../../../../injection/injection.dart';
import '../../../onboarding/domain/entities/user_profile_entity.dart';
import '../cubits/profile_cubit.dart';
import '../cubits/profile_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => ProfileCubit(getProfile: getIt())..loadProfile(),
        child: const _ProfileView(),
      );
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) => BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: Text(LocaleKeys.profile_page_title.tr())),
            body: switch (state.status) {
              ProfileStatus.loading ||
              ProfileStatus.initial =>
                const Center(child: CircularProgressIndicator.adaptive()),
              ProfileStatus.error => _ErrorProfile(
                  onRetry: context.read<ProfileCubit>().loadProfile,
                ),
              ProfileStatus.loaded => _ProfileContent(profile: state.profile!),
            },
          );
        },
      );
}

class _ProfileContent extends StatelessWidget {
  final UserProfileEntity profile;
  const _ProfileContent({required this.profile});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        100,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.xl,
          ),
          child: Center(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: AppSpacing.md,
                  ),
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(
                        alpha: 0.1,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        profile.sex == Sex.male ? '👨' : '👩',
                        style: const TextStyle(fontSize: 52),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    LocaleKeys.profile_page_title.tr(),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  profile.goal.label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.md,
          ),
          child: _GoalCard(
            goal: profile.dailyCalorieGoal,
            isDark: isDark,
            theme: theme,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.sm,
          ),
          child: _SectionTitle(
            LocaleKeys.profile_page_section_physical.tr(),
            theme,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.md,
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    right: AppSpacing.sm,
                  ),
                  child: _StatCard(
                    icon: '⚖️',
                    label: LocaleKeys.profile_page_label_weight.tr(),
                    value: '${profile.weightKg.toStringAsFixed(1)} kg',
                    isDark: isDark,
                    theme: theme,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    right: AppSpacing.sm,
                  ),
                  child: _StatCard(
                    icon: '📏',
                    label: LocaleKeys.profile_page_label_height.tr(),
                    value: '${profile.heightCm.toStringAsFixed(0)} cm',
                    isDark: isDark,
                    theme: theme,
                  ),
                ),
              ),
              Expanded(
                child: _StatCard(
                  icon: '🎂',
                  label: LocaleKeys.profile_page_label_age.tr(),
                  value: LocaleKeys.profile_page_age_value.tr(namedArgs: {
                    'age': '${profile.age}',
                  }),
                  isDark: isDark,
                  theme: theme,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.sm,
          ),
          child: _SectionTitle(
            LocaleKeys.profile_page_section_goal.tr(),
            theme,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.sm,
          ),
          child: _InfoCard(
            icon: profile.activityLevel == ActivityLevel.sedentary
                ? '🛋️'
                : profile.activityLevel == ActivityLevel.light
                    ? '🚶'
                    : profile.activityLevel == ActivityLevel.moderate
                        ? '🏃'
                        : profile.activityLevel == ActivityLevel.active
                            ? '🏋️'
                            : '🔥',
            label: LocaleKeys.profile_page_label_activity.tr(),
            value: profile.activityLevel.label,
            isDark: isDark,
            theme: theme,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.xl,
          ),
          child: _InfoCard(
            icon: profile.goal == Goal.loseWeight
                ? '🔥'
                : profile.goal == Goal.maintain
                    ? '⚖️'
                    : '💪',
            label: LocaleKeys.profile_page_label_goal.tr(),
            value: profile.goal.label,
            isDark: isDark,
            theme: theme,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.sm,
          ),
          child: _SectionTitle(
            LocaleKeys.profile_page_section_appearance.tr(),
            theme,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.xl,
          ),
          child: _ThemeCard(
            isDark: isDark,
            theme: theme,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.sm,
          ),
          child: _SectionTitle(
            LocaleKeys.profile_page_section_account.tr(),
            theme,
          ),
        ),
        OutlinedButton.icon(
          onPressed: () => _confirmReset(context),
          icon: const Icon(
            Icons.refresh_rounded,
            color: AppColors.primary,
          ),
          label: Text(LocaleKeys.profile_page_btn_redo.tr()),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
          ),
        ),
      ],
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(LocaleKeys.profile_page_dialog_title.tr()),
        content: Text(LocaleKeys.profile_page_dialog_content.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(LocaleKeys.profile_page_btn_cancel.tr()),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(LocaleKeys.profile_page_btn_continue.tr()),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('onboarding_done', false);
      if (context.mounted) context.go(RouteNames.onboarding);
    }
  }
}

class _GoalCard extends StatelessWidget {
  final int goal;
  final bool isDark;
  final ThemeData theme;

  const _GoalCard({
    required this.goal,
    required this.isDark,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    LocaleKeys.profile_page_daily_goal_label.tr(),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: Colors.white70),
                  ),
                ),
                Text(
                  '$goal kcal',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Text('🎯', style: TextStyle(fontSize: 48)),
          ],
        ),
      );
}

class _StatCard extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final bool isDark;
  final ThemeData theme;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.cardLight,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.04),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                icon,
                style: const TextStyle(
                  fontSize: 24,
                ),
              ),
            ),
            Text(
              value,
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
      );
}

class _InfoCard extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final bool isDark;
  final ThemeData theme;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.cardLight,
          borderRadius: BorderRadius.circular(
            AppSpacing.cardRadius,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: isDark ? 0.15 : 0.04,
              ),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                right: AppSpacing.md,
              ),
              child: Text(
                icon,
                style: const TextStyle(
                  fontSize: 24,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
                ),
                Text(
                  value,
                  style: theme.textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ],
        ),
      );
}

class _ThemeCard extends StatelessWidget {
  final bool isDark;
  final ThemeData theme;

  const _ThemeCard({required this.isDark, required this.theme});

  @override
  Widget build(BuildContext context) => BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) => Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark : AppColors.cardLight,
            borderRadius: BorderRadius.circular(
              AppSpacing.cardRadius,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: isDark ? 0.15 : 0.04,
                ),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  bottom: AppSpacing.md,
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        right: AppSpacing.sm,
                      ),
                      child: Text(
                        '🎨',
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ),
                    Text(
                      LocaleKeys.profile_page_label_theme.tr(),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: AppSpacing.sm,
                      ),
                      child: _ThemeOption(
                        label: LocaleKeys.profile_page_theme_light.tr(),
                        isSelected: themeMode == ThemeMode.light,
                        onTap: () => context.read<ThemeCubit>().setTheme(
                              ThemeMode.light,
                            ),
                        isDark: isDark,
                        theme: theme,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: AppSpacing.sm,
                      ),
                      child: _ThemeOption(
                        label: LocaleKeys.profile_page_theme_dark.tr(),
                        isSelected: themeMode == ThemeMode.dark,
                        onTap: () => context.read<ThemeCubit>().setTheme(
                              ThemeMode.dark,
                            ),
                        isDark: isDark,
                        theme: theme,
                      ),
                    ),
                  ),
                  Expanded(
                    child: _ThemeOption(
                      label: LocaleKeys.profile_page_theme_auto.tr(),
                      isSelected: themeMode == ThemeMode.system,
                      onTap: () => context.read<ThemeCubit>().setTheme(
                            ThemeMode.system,
                          ),
                      isDark: isDark,
                      theme: theme,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}

class _ThemeOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;
  final ThemeData theme;

  const _ThemeOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : (isDark
                    ? AppColors.chipBackgroundDark
                    : AppColors.chipBackgroundLight),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: isSelected ? Colors.white : AppColors.textSecondaryLight,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final ThemeData theme;
  const _SectionTitle(this.title, this.theme);

  @override
  Widget build(BuildContext context) => Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w800,
        ),
      );
}

class _ErrorProfile extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorProfile({required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.only(
                bottom: AppSpacing.md,
              ),
              child: Text(
                '😕',
                style: TextStyle(
                  fontSize: 48,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                bottom: AppSpacing.md,
              ),
              child: Text(
                LocaleKeys.profile_page_not_found.tr(),
                textAlign: TextAlign.center,
              ),
            ),
            ElevatedButton(
              onPressed: () => context.go(
                RouteNames.onboarding,
              ),
              child: Text(
                LocaleKeys.profile_page_btn_onboarding.tr(),
              ),
            ),
          ],
        ),
      );
}
