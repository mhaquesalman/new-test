import 'package:davsingh/config/colors.dart';
import 'package:davsingh/config/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPageData {
  final String image;
  final String title;
  final String subtitle;
  OnboardingPageData({required this.image, required this.title, required this.subtitle});
}

class OnboardingPageView extends StatelessWidget {
  final OnboardingPageData pageData;
  const OnboardingPageView({super.key, required this.pageData});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(40.w),
      child: Align(
        alignment: Alignment(0, -0.4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Image.asset(
              pageData.image,
              height: 300.h,
              fit: BoxFit.contain,
            ),

            Text(
              pageData.title,
              textAlign: TextAlign.center,
              style: customTextStyle(fontSize: 20),
            ),

            verticalSpace(10),

            Text(
              pageData.subtitle,
              textAlign: TextAlign.center,
              style: customTextStyle(fontSize: 14, color: appTextColor2),
            ),
          ],
        ),
      ),
    );
  }
}