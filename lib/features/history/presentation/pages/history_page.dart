import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/enums.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../injection/injection.dart';
import '../../../dashboard/domain/usecases/get_daily_meals_usecase.dart';
import '../../../dashboard/domain/usecases/get_days_with_meals_usecase.dart';
import '../../../onboarding/domain/usecases/get_user_profile_usecase.dart';
import '../cubits/history_cubit.dart';
import '../cubits/history_state.dart';
import '../widgets/history_day_card.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => HistoryCubit(
          getProfile: getIt<GetUserProfileUseCase>(),
          getDays: getIt<GetDaysWithMealsUseCase>(),
          getMeals: getIt<GetDailyMealsUseCase>(),
        )..loadHistory(),
        child: const _HistoryView(),
      );
}

class _HistoryView extends StatelessWidget {
  const _HistoryView();

  @override
  Widget build(BuildContext context) => BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          final cubit = context.read<HistoryCubit>();
          return Scaffold(
            appBar: AppBar(title: Text(LocaleKeys.history_page_title.tr())),
            body: Column(
              children: [
                _FilterBar(
                  current: state.filter,
                  onChanged: cubit.setFilter,
                ),
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: cubit.loadHistory,
                    child: switch (state.status) {
                      HistoryStatus.loading => const _ShimmerHistory(),
                      HistoryStatus.loaded when state.filteredDays.isEmpty =>
                        _HistoryEmpty(
                            onScan: () => context.go(RouteNames.scanner)),
                      HistoryStatus.error => _ErrorState(
                          message: state.errorMessage ??
                              LocaleKeys.history_page_error.tr(),
                          onRetry: cubit.loadHistory,
                        ),
                      _ => ListView.builder(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.md,
                            AppSpacing.sm,
                            AppSpacing.md,
                            100,
                          ),
                          itemCount: state.filteredDays.length,
                          itemBuilder: (_, i) =>
                              HistoryDayCard(day: state.filteredDays[i]),
                        ),
                    },
                  ),
                ),
              ],
            ),
          );
        },
      );
}

class _FilterBar extends StatelessWidget {
  final HistoryFilter current;
  final ValueChanged<HistoryFilter> onChanged;

  const _FilterBar({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filters = [
      (
        filter: HistoryFilter.week,
        label: LocaleKeys.history_page_filter_7days.tr()
      ),
      (
        filter: HistoryFilter.month,
        label: LocaleKeys.history_page_filter_30days.tr()
      ),
      (
        filter: HistoryFilter.all,
        label: LocaleKeys.history_page_filter_all.tr()
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: filters.map((f) {
          final isSelected = current == f.filter;
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: GestureDetector(
              onTap: () => onChanged(f.filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacing.chipRadius),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.divider,
                  ),
                ),
                child: Text(
                  f.label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: isSelected
                        ? Colors.white
                        : AppColors.textSecondaryLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _HistoryEmpty extends StatelessWidget {
  final VoidCallback onScan;
  const _HistoryEmpty({required this.onScan});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.lg),
              child: Text('📊', style: TextStyle(fontSize: 64)),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(
                LocaleKeys.history_page_empty_title.tr(),
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: Text(
                LocaleKeys.history_page_empty_subtitle.tr(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondaryLight,
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            ElevatedButton.icon(
              onPressed: onScan,
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: Text(LocaleKeys.history_page_btn_scan.tr()),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.md),
              child: Icon(
                Icons.error_outline_rounded,
                size: 48,
                color: AppColors.error,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Text(message, textAlign: TextAlign.center),
            ),
            ElevatedButton(
              onPressed: onRetry,
              child: Text(LocaleKeys.history_page_btn_retry.tr()),
            ),
          ],
        ),
      );
}

class _ShimmerHistory extends StatelessWidget {
  const _ShimmerHistory();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? AppColors.shimmerBaseDark : AppColors.shimmerBase,
      highlightColor:
          isDark ? AppColors.shimmerHighlightDark : AppColors.shimmerHighlight,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: 4,
        itemBuilder: (_, __) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Container(
            height: 110,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            ),
          ),
        ),
      ),
    );
  }
}
