import 'package:davsingh/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/colors.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final bool isObscure;
  final String? error;
  final String hint;
  final Widget? prefixIcon;
  final TextInputAction textInputAction;
  final TextInputType? textInputType;
  final void Function()? onPasswordVisibilityChange;
  final void Function()? onSubmit;
  final double verticalPadding;
  final double horizontalPadding;
  final bool isPassword;
  final double borderRadius;

  const CustomTextField({
    super.key,
    this.label,
    required this.controller,
    this.focusNode,
    this.isObscure = false,
    this.error,
    required this.hint,
    this.prefixIcon,
    this.textInputAction = TextInputAction.next,
    this.textInputType,
    this.onPasswordVisibilityChange,
    this.onSubmit,
    this.verticalPadding = 10,
    this.horizontalPadding = 15,
    this.borderRadius = 10,
    this.isPassword = false
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding.h, horizontal: horizontalPadding.w),
      child: TextField(
        focusNode: focusNode,
        controller: controller,
        obscureText: isObscure,
        style: const TextStyle(fontSize: 16.0),
        keyboardType: textInputType,
        textInputAction: textInputAction,
        onSubmitted: (_) {
          if (onSubmit != null) onSubmit!();
        },
        decoration: InputDecoration(
          labelText: label,
          contentPadding: const EdgeInsets.all(16),
          errorText: error,
          labelStyle: TextStyle(fontSize: 16.0, color: appOutlines),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(color: appOutlines),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(color: appOutlines),
          ),
          hintText: hint,
          prefixIcon: prefixIcon,
          prefixIconColor: Colors.black.withValues(alpha: 0.4),
          suffixIconColor: Colors.black.withValues(alpha: 0.4),
          suffixIcon: isPassword
              ? Theme(
                data: ThemeData(
                    splashFactory: NoSplash.splashFactory,
                ),
                child: IconButton(
                  icon: isObscure
                  ? Image.asset(Assets.images.passwordClosed.path)
                  : Image.asset(Assets.images.passwordOpen.path),
                  onPressed: () {
                      if (onPasswordVisibilityChange != null) onPasswordVisibilityChange!();
                    },
                ),
              ) : null,
        ),
      ),
    );
  }
}