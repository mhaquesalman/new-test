import 'package:davsingh/config/colors.dart';
import 'package:davsingh/config/context_extension.dart';
import 'package:davsingh/config/utils.dart';
import 'package:davsingh/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../common_widgets/gradient_background.dart';
import 'onboarding_pageview.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPageData> _pages = [
    OnboardingPageData(
      image: Assets.images.onboardingMessaging.path,
      title: 'Secure Messaging',
      subtitle: 'Communicate clearly and respectfully in one place',
    ),
    OnboardingPageData(
      image: Assets.images.onboardingCalendar.path,
      title: 'Shared Calendar',
      subtitle: 'Stay in sync with shared  schedules and appointments.',
    ),
    OnboardingPageData(
      image: Assets.images.onboardingExpense.path,
      title: 'Expense Tracking',
      subtitle: 'Manage and track shared expenses.',
    ),
  ];


  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Future<void> _completeOnboarding() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setBool('onboarding_seen', true);
  //   if (mounted) {
  //     Navigator.of(context).pushReplacementNamed('/home');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              return OnboardingPageView(pageData: _pages[index]);
            },
          ),

          // Top-right Skip button
          Positioned(
            top: 50.h,
            right: 24.w,
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Skip',
                style: customTextStyle(color: appTextColor2),
              ),
            ),
          ),

          Positioned(
            bottom: 60.h,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: _pages.length,
                  effect: ScrollingDotsEffect(
                    activeDotColor: appPrimary,
                    dotColor: appBlueLite,
                    dotHeight: 8.h,
                    dotWidth: 8.w,
                  ),
                ),

                verticalSpace(30),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Container(
                    width: context.deviceScreenWidth,
                    decoration: BoxDecoration(
                      gradient: gradientBackground(),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                      ),
                      child: Text(
                        _currentPage == _pages.length - 1
                            ? 'Get Started'
                            : 'Next',
                        style: customTextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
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