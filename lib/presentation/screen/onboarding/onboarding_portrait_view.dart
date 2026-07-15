import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_constant.dart';
import '../../../l10n/l10n.dart';
import '../../route/app_router.gr.dart';
import '../../theme/base/theme_extension.dart';
import '../../theme/text/app_text.dart';
import '../../widgets/buttons/_primary_button.dart';
import 'cubits/onboarding_cubit.dart';

class OnboardingPortraitView extends StatelessWidget {
  const OnboardingPortraitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  context.colors.primary.withValues(alpha: 0.05),
                  context.colors.background,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () =>
                        context.read<OnboardingCubit>().completeOnboarding(),
                    child: AppText.bodyMediumBold(
                      "Skip",
                      color: context.colors.primary,
                    ),
                  ),
                ),
                Expanded(
                  child: PageView(
                    onPageChanged: context
                        .read<OnboardingCubit>()
                        .onPageChanged,
                    children: [
                      _OnboardingPage(
                        title: context.l10n.onboarding1Title,
                        description: context.l10n.onboarding1Desc,
                        icon: Icons.auto_graph_rounded,
                        color: context.colors.primary,
                      ),
                      _OnboardingPage(
                        title: context.l10n.onboarding2Title,
                        description: context.l10n.onboarding2Desc,
                        icon: Icons.notifications_active_rounded,
                        color: Colors.orange,
                      ),
                      _OnboardingPage(
                        title: context.l10n.onboarding3Title,
                        description: context.l10n.onboarding3Desc,
                        icon: Icons.shield_rounded,
                        color: Colors.green,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(AppConstant.horizontalGap24),
                  child: Column(
                    children: [
                      const _PageIndicator(),
                      Gap(AppConstant.verticalGap16 * 2),
                      BlocConsumer<OnboardingCubit, OnboardingState>(
                        listener: (context, state) {
                          if (state.status.isSuccess) {
                            context.replaceRoute(const HomeRoute());
                          }
                        },
                        builder: (context, state) {
                          final isLastPage = state.currentPage == 2;
                          return PrimaryButton(
                            onPressed: () {
                              if (isLastPage) {
                                context
                                    .read<OnboardingCubit>()
                                    .completeOnboarding();
                              } else {
                                context
                                    .read<OnboardingCubit>()
                                    .completeOnboarding();
                              }
                            },
                            title: isLastPage ? context.l10n.getStarted : "Continue",
                            backgroundColor: context.colors.primary,
                            titleColor: context.colors.onPrimary,
                            borderRadius: AppConstant.borderRadius20,
                            size: const Size(double.infinity, 60),
                          );
                        },
                      ),
                      Gap(AppConstant.verticalGap16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppConstant.horizontalGap16 * 2,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(AppConstant.horizontalGap16 * 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 120, color: color),
          ),
          Gap(AppConstant.verticalGap16 * 3),
          AppText.headlineLargeBold(
            title,
            color: context.colors.onSurface,
            textAlign: TextAlign.center,
          ),
          Gap(AppConstant.verticalGap16),
          AppText.bodyLarge(
            description,
            color: context.colors.onSurface.withValues(alpha: 0.7),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final isSelected = state.currentPage == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isSelected ? 32 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.primary
                    : context.colors.primary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        );
      },
    );
  }
}
