import 'package:davsingh/config/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

SizedBox verticalSpace(double height) => SizedBox(height: height.h,);
SizedBox horizontalSpace(double width) => SizedBox(width: width.w,);

TextStyle customTextStyle({
  Color color = appTextColor,
  double fontSize = 16,
  FontStyle fontStyle = FontStyle.normal,
  FontWeight fontWeight = FontWeight.w500}) =>
    GoogleFonts.poppins(color: color, fontWeight: fontWeight, fontStyle: fontStyle, fontSize: fontSize.sp);