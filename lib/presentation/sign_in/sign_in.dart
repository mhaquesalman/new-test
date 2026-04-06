import 'package:davsingh/config/colors.dart';
import 'package:davsingh/config/context_extension.dart';
import 'package:davsingh/config/routes.dart';
import 'package:davsingh/config/utils.dart';
import 'package:davsingh/gen/assets.gen.dart';
import 'package:davsingh/presentation/common_widgets/custom_elevated.dart';
import 'package:davsingh/presentation/common_widgets/custom_textfield.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isObscure = true;
  bool rememberMe = true;

  @override
  void initState() {

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        dragStartBehavior: DragStartBehavior.start,
        child: Container(
          constraints: BoxConstraints(
            minHeight: context.deviceScreenHeight
          ),
          child: Center(
            child: Column(
              children: [
                Image.asset(Assets.images.onboardngCoParenting.path),
                verticalSpace(20),
                Center(child: Text("Log In", style: customTextStyle(fontSize: 30, fontWeight: FontWeight.w600),)),
                verticalSpace(20),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  width: double.infinity,
                  child: Text('Enter Email', style: customTextStyle(fontSize: 15),),
                ),
                CustomTextField(controller: emailController, hint: "xyz@gmail.com"),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  width: double.infinity,
                  child: Text('Password', style: customTextStyle(fontSize: 15),),
                ),
                CustomTextField(
                  controller: passwordController,
                  hint: "*****",
                  isPassword: true,
                  isObscure: isObscure,
                  onPasswordVisibilityChange: () {
                    setState(() {
                      isObscure = !isObscure;
                    });
                  },
                ),
                verticalSpace(15),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(6)
                            ),
                            width: 22.w,
                            height: 22.h,
                            child: Checkbox(
                                activeColor: Colors.transparent,
                                side: WidgetStateBorderSide.resolveWith((states) {
                                  return BorderSide.none;
                                }),
                                checkColor: Colors.black,
                                value: rememberMe,
                                onChanged: (value) {
                                  setState(() {
                                    rememberMe = value!;
                                  });
                                }),
                          ),
                          horizontalSpace(8),
                          Text("Remember me", style: customTextStyle(fontWeight: FontWeight.w400, fontSize: 14),)
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          // context.screenPush(OtpEmailScreen());
                        },
                        child: Text("Forgot Password?",
                          style: customTextStyle(color: appBlue700, fontSize: 14),),
                      ),
                    ],
                  ),
                ),
                verticalSpace(15),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: CustomElevated(onPress: () {}, label: "Sign In"),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?", style: customTextStyle(fontSize: 15, color: appTextColor2),),
                    TextButton(onPressed: () {
                      context.screenPush(AppRoutes.signUp);
                    }, child: Text("Sign Up", style: customTextStyle(color: appBlue700, fontWeight: FontWeight.w600),))
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
