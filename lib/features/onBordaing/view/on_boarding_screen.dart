import 'package:flutter/material.dart';
import 'package:news/core/data/local_data/preferences_manager.dart';
import 'package:news/features/auth/login/login_screen.dart';
import 'package:news/features/onBordaing/model/page_view_model.dart';
import 'package:news/features/onBordaing/controller/onboarding_controller.dart';
import 'package:news/features/onBordaing/view/widget/custom_page_view.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});
  _finish(BuildContext context) {
    PreferencesManager().setBool('onBoarding_complete', true);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (BuildContext context) {
          return LoginScreen();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => OnboardingController(),
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xffF5F5F5),
            actions: [
              Consumer<OnboardingController>(
                builder: (BuildContext context, value, Widget? child) {
                  return value.lastPage
                      ? SizedBox()
                      : TextButton(
                          onPressed: () {
                            _finish(context);
                          },
                          child: Text(
                            'Skip',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Expanded(
                  child: Consumer(
                    builder:
                        (
                          BuildContext context,
                          OnboardingController controller,
                          Widget? child,
                        ) {
                          return PageView.builder(
                            onPageChanged: (index) {
                              context
                                  .read<OnboardingController>()
                                  .pageChangeIndex(index);
                            },
                            controller: controller.pageController,
                            itemCount: pageViewList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return CustomPageView(
                                modelCard: pageViewList[index],
                              );
                            },
                          );
                        },
                  ),
                ),
                Consumer<OnboardingController>(
                  builder: (BuildContext context, value, Widget? child) {
                    return SmoothPageIndicator(
                      controller: value.pageController, // PageController
                      count: 3,
                      effect: SwapEffect(
                        activeDotColor: Color(0xffC53030),
                      ), // your preferred effect
                    );
                    // return Row(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: List.generate(
                    //     3,
                    //     (index) => Container(
                    //       margin: EdgeInsets.all(3),
                    //       height: 16,
                    //       width: 16,
                    //       decoration: BoxDecoration(
                    //         color: value.currentIndex == index
                    //             ? Color(0xffC53030)
                    //             : Color(0xffD3D3D3),
                    //         shape: BoxShape.circle,
                    //       ),
                    //     ),
                    //   ),
                    // );
                  },
                ),

                SizedBox(height: 162),
                Consumer<OnboardingController>(
                  builder:
                      (
                        BuildContext context,
                        OnboardingController value,
                        Widget? child,
                      ) {
                        return ElevatedButton(
                          onPressed: () {
                            if (!value.lastPage) {
                              context
                                  .read<OnboardingController>()
                                  .nextPageController();
                            } else {
                              _finish(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(
                              MediaQuery.of(context).size.width,
                              52,
                            ),
                          ),
                          child: Consumer<OnboardingController>(
                            builder:
                                (BuildContext context, value, Widget? child) {
                                  return value.lastPage
                                      ? Text('Get Started')
                                      : Text('Next');
                                },
                          ),
                        );
                      },
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}
