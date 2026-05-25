import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/enums.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/home_widget_service.dart';
import '../../../../injection/injection.dart';
import '../../../dashboard/domain/usecases/add_meal_usecase.dart';
import '../../../dashboard/presentation/cubits/dashboard_cubit.dart';
import '../../domain/usecases/scan_food_usecase.dart';
import '../cubits/scanner_cubit.dart';
import '../cubits/scanner_state.dart';
import '../widgets/add_meal_sheet.dart';
import '../widgets/food_result_card.dart';
import '../widgets/scanner_idle.dart';
import '../widgets/scanner_loading.dart';

class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => ScannerCubit(
          scanFood: getIt<ScanFoodUseCase>(),
          addMeal: getIt<AddMealUseCase>(),
          homeWidget: getIt<HomeWidgetService>(),
        ),
        child: const _ScannerView(),
      );
}

class _ScannerView extends StatelessWidget {
  const _ScannerView();

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<ScannerCubit, ScannerState>(
        listenWhen: (prev, curr) =>
            prev.mealAdded != curr.mealAdded || prev.status != curr.status,
        listener: (context, state) {
          if (state.mealAdded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: Icon(
                        Icons.check_circle_rounded,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      LocaleKeys.scanner_page_meal_added_success.tr(),
                    ),
                  ],
                ),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
            getIt<DashboardCubit>().loadDashboard();
            context.read<ScannerCubit>().reset();
            context.go(RouteNames.dashboard);
          }
          if (state.status == ScannerStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage ??
                      LocaleKeys.scanner_page_error_analyzing.tr(),
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<ScannerCubit>();
          return Scaffold(
            appBar: AppBar(
              title: Text(
                LocaleKeys.scanner_page_title.tr(),
              ),
              leading: state.status != ScannerStatus.idle
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: cubit.reset,
                    )
                  : null,
            ),
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: switch (state.status) {
                ScannerStatus.idle => ScannerIdle(
                    key: const ValueKey('idle'),
                    onCamera: cubit.pickFromCamera,
                    onGallery: cubit.pickFromGallery,
                  ),
                ScannerStatus.analyzing =>
                  const ScannerLoading(key: ValueKey('loading')),
                ScannerStatus.result => FoodResultCard(
                    key: const ValueKey('result'),
                    food: state.scannedFood!,
                    onAdd: () => _showAddSheet(context, cubit),
                    onRescan: cubit.reset,
                  ),
                ScannerStatus.error => ScannerIdle(
                    key: const ValueKey('idle_error'),
                    onCamera: cubit.pickFromCamera,
                    onGallery: cubit.pickFromGallery,
                  ),
              },
            ),
          );
        },
      );

  void _showAddSheet(BuildContext context, ScannerCubit cubit) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => AddMealSheet(
          onConfirm: (mealType, portion) =>
              cubit.confirmMeal(mealType, portion),
        ),
      );
}
