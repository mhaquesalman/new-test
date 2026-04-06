import 'package:davsingh/config/context_extension.dart';
import 'package:davsingh/config/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'gradient_background.dart';

class CustomElevated extends StatelessWidget {
  final void Function() onPress;
  final String label;
  const CustomElevated({super.key, required this.onPress, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.deviceScreenWidth,
      height: 52.h,
      decoration: BoxDecoration(
        gradient: gradientBackground(),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: ElevatedButton(
        onPressed: () => onPress(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.symmetric(vertical: 16.0),
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(30.0.r),
          // ),
        ),
        child: Text(label, style: customTextStyle(color: Colors.white, fontSize: 16.sp)),
      ),
    );
  }
}