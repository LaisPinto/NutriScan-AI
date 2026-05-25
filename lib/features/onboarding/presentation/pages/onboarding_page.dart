import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/enums.dart';
import '../../../../core/router/route_names.dart';
import '../../../../injection/injection.dart';
import '../cubits/onboarding_cubit.dart';
import '../cubits/onboarding_state.dart';
import '../widgets/steps/step_welcome.dart';
import '../widgets/steps/step_sex.dart';
import '../widgets/steps/step_age.dart';
import '../widgets/steps/step_weight.dart';
import '../widgets/steps/step_height.dart';
import '../widgets/steps/step_goal.dart';
import '../widgets/steps/step_activity.dart';
import '../widgets/steps/step_result.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => OnboardingCubit(
          calculateGoal: getIt(),
          saveProfile: getIt(),
        ),
        child: const _OnboardingView(),
      );
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _animateToPage(int page) => _pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<OnboardingCubit, OnboardingState>(
        listenWhen: (prev, curr) =>
            prev.step != curr.step || prev.status != curr.status,
        listener: (context, state) {
          if (state.status == OnboardingStatus.success) {
            _animateToPage(7);
            return;
          }
          if (state.status == OnboardingStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(state.errorMessage ??
                      LocaleKeys.onboarding_page_error_goal.tr())),
            );
          }
          _animateToPage(state.step);
        },
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();

          return Scaffold(
            body: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                StepWelcome(onStart: cubit.nextStep),
                StepSex(
                  selected: state.sex,
                  onChanged: cubit.setSex,
                  onNext: cubit.nextStep,
                  onBack: cubit.previousStep,
                ),
                StepAge(
                  age: state.age,
                  onChanged: cubit.setAge,
                  onNext: cubit.nextStep,
                  onBack: cubit.previousStep,
                ),
                StepWeight(
                  weightKg: state.weightKg,
                  onChanged: cubit.setWeight,
                  onNext: cubit.nextStep,
                  onBack: cubit.previousStep,
                ),
                StepHeight(
                  heightCm: state.heightCm,
                  onChanged: cubit.setHeight,
                  onNext: cubit.nextStep,
                  onBack: cubit.previousStep,
                ),
                StepGoal(
                  selected: state.goal,
                  onChanged: cubit.setGoal,
                  onNext: cubit.nextStep,
                  onBack: cubit.previousStep,
                ),
                StepActivity(
                  selected: state.activityLevel,
                  onChanged: cubit.setActivityLevel,
                  onNext: cubit.calculateAndSave,
                  onBack: cubit.previousStep,
                  isLoading: state.status == OnboardingStatus.calculating,
                ),
                if (state.dailyCalorieGoal != null)
                  StepResult(
                    dailyCalorieGoal: state.dailyCalorieGoal!,
                    onGoToDashboard: () => context.go(RouteNames.dashboard),
                  )
                else
                  const SizedBox.shrink(),
              ],
            ),
          );
        },
      );
}
