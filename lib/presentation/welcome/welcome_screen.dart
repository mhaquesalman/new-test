import 'package:davsingh/config/utils.dart';
import 'package:davsingh/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            Assets.images.welcomeBg.path,
            width: double.infinity,
            height: 610.h,
            fit: BoxFit.cover,
          ),
          Align(
            child: Column(
              spacing: 10.h,
              mainAxisSize: MainAxisSize.min,
              children: [
               Image.asset(Assets.images.onboardngCoParenting.path),
               RichText(text: TextSpan(
                 text: "CO-",
                 style: customTextStyle(fontSize: 36, fontWeight: FontWeight.w400),
                 children: [
                   TextSpan(text: "Parenting", style: customTextStyle(fontSize: 36, fontWeight: FontWeight.bold))
                 ]
               ))
              ],
            ),
          )
        ],
      ),
    );
  }
}
