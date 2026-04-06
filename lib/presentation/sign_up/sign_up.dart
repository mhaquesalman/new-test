import 'package:davsingh/config/colors.dart';
import 'package:davsingh/config/context_extension.dart';
import 'package:davsingh/config/utils.dart';
import 'package:davsingh/gen/assets.gen.dart';
import 'package:davsingh/presentation/common_widgets/custom_elevated.dart';
import 'package:davsingh/presentation/common_widgets/custom_textfield.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  bool isObscure = true;
  bool isObscure2 = true;
  String? selectedItem;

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
                Center(child: Text("Sign Up", style: customTextStyle(fontSize: 30, fontWeight: FontWeight.w600),)),
                verticalSpace(20),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  width: double.infinity,
                  child: Text('Full Name', style: customTextStyle(fontSize: 15),),
                ),
                CustomTextField(controller: nameController, hint: "xyz@gmail.com"),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  width: double.infinity,
                  child: Text('Email', style: customTextStyle(fontSize: 15),),
                ),
                CustomTextField(controller: emailController, hint: "xyz@gmail.com"),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  width: double.infinity,
                  child: Text('Role', style: customTextStyle(fontSize: 15),),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 2.h),
                  decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        side: BorderSide(color: appOutlines),
                      )),
                  child: DropdownButton<String>(
                    dropdownColor: Colors.white,
                    style: customTextStyle(),
                    isExpanded: true,
                    value: selectedItem,
                    underline: Container(),
                    hint: Text('Mother'),
                    items: ['Mother', 'Father'].map((String item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item, style: customTextStyle(),),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedItem = newValue;
                      });
                    },
                  ),
                ),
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
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  width: double.infinity,
                  child: Text('Confirm Password', style: customTextStyle(fontSize: 15),),
                ),
                CustomTextField(
                  controller: confirmPassController,
                  hint: "*****",
                  isPassword: true,
                  isObscure: isObscure2,
                  onPasswordVisibilityChange: () {
                    setState(() {
                      isObscure2 = !isObscure2;
                    });
                  },
                ),
                verticalSpace(20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: CustomElevated(onPress: () {}, label: "Sign Up"),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?", style: customTextStyle(fontSize: 15, color: appTextColor2),),
                    TextButton(onPressed: () {
                      context.screenPop();
                    }, child: Text("Sign In", style: customTextStyle(color: appBlue700, fontWeight: FontWeight.w600),))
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
