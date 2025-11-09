import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/core/constants/colors.dart';
import 'package:notista/core/routes/AppRoutes.dart';
import 'package:notista/features/sample_feature/presentation/pages/Auth_pages/loginScreen.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../bloc/onboarding_bloc/onboarding_bloc.dart';
import '../../bloc/onboarding_bloc/onboarding_event.dart';
import '../../bloc/onboarding_bloc/onboarding_state.dart';
import '../../widgets/onboarding_widget/onboardingWidget.dart';

class OnboardingScreen extends StatelessWidget {
  final PageController _controller = PageController();

  final List<Widget> pages = const [
    OnboardingPageView(
      image: 'assets/onboarding/page1.png',
      title: 'Welcome to Notista',
      subtitle:
          'Take control of your ideas, tasks, and plans — all in one smart, organized place.',
    ),
    OnboardingPageView(
      image: 'assets/onboarding/page2.png',
      title: 'Privacy First, Always',
      subtitle:
          'Your notes are encrypted, securely stored, and accessible only by you — because your thoughts deserve protection.',
    ),
    OnboardingPageView(
      image: 'assets/onboarding/page3.png',
      title: 'Get Started',
      subtitle:
          'Create your first private note and begin your journey to smarter, safer productivity.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<OnboardingBloc, OnboardingState>(
          builder: (context, state) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top:12,right: 10),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(onPressed: () {
                      context.read<OnboardingBloc>().add(CompleteOnboardingEvent());
                      context.go(AppRoutes.loginScreen);
                    }, child: Text('Skip',style: TextStyle(fontSize: 14,color: Colors.grey.shade500),)),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    onPageChanged: (index) => context
                        .read<OnboardingBloc>()
                        .add(PageChangedEvent(index)),
                    itemCount: pages.length,
                    itemBuilder: (_, i) => pages[i],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: List.generate(
                          pages.length,
                          (index) => GestureDetector(
                            onTap: () {
                              _controller.animateToPage(
                                index,
                                duration: Duration(microseconds: 300),
                                curve: Curves.easeInOut,
                              );
                              context.read<OnboardingBloc>().add(
                                PageChangedEvent(index),
                              );
                            },
                            child: AnimatedContainer(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: state.currentPage == index
                                    ? MyColors.primary
                                    : Colors.grey,
                              ),
                              height: 7,
                              width: state.currentPage == index ? 24 : 7,
                              duration: const Duration(milliseconds: 300),
                            ),
                          ),
                        ),
                      ),
                      state.currentPage == pages.length - 1
                          ? ElevatedButton(
                              onPressed: () {
                                context.read<OnboardingBloc>().add(
                                  CompleteOnboardingEvent(),
                                );
                                context.go(AppRoutes.loginScreen);
                              },
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                backgroundColor: MyColors.primary,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text("Get Started"),
                            )
                          : ElevatedButton(
                              onPressed: () {
                                _controller.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                shape: const CircleBorder(),
                                padding: const EdgeInsets.all(16),
                                backgroundColor:MyColors.primary,
                                foregroundColor: Colors.white,
                              ),
                              child: const Icon(PhosphorIconsLight.caretRight, size: 24),
                            ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}
