import 'package:davsingh/config/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/utils.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;
  ValueNotifier<int> fillUpTo = ValueNotifier(0);
  String code = "";


  void onFocusChanged() {
    final current = focusNodes.indexWhere((n) => n.hasFocus);
    if (current == -1) return; // nothing focused

    if (controllers[current].text.isEmpty && current != fillUpTo.value) {
      focusNodes[fillUpTo.value].requestFocus();
    } else {
      focusNodes[current].requestFocus();
    }
  }

  void updateFocus() {
    final next = fillUpTo.value;
    if (next < 4) {
      focusNodes[next].requestFocus();
    }
  }

  @override
  void initState() {
    controllers = List.generate(4, (index) => TextEditingController());
    focusNodes = List.generate(4, (index) => FocusNode());
    fillUpTo.addListener(updateFocus);
    // for (final node in focusNodes) {
    //   node.addListener(onFocusChanged);
    // }
    super.initState();
  }

  @override
  void dispose() {
    for (final node in focusNodes) {
      // node.removeListener(onFocusChanged);
      node.dispose();
    }
    fillUpTo.removeListener(updateFocus);
    fillUpTo.dispose();
    for (final c in controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(),
      ),
      body: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 18.w, bottom: 20.h),
          child: Text("OTP Code Verification", style: customTextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
        ),
        Padding(
          padding: EdgeInsets.only(left: 18.w, bottom: 10.h),
          child: Text("Code has been sent to xyz@gmail.com", style: customTextStyle(fontSize: 14, fontWeight: FontWeight.w400),),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(4, (index) {
            return SizedBox(
                  width: 60.w,
                  height: 60.h,
                  child: TextField(
                    readOnly: false,
                    controller: controllers[index],
                    focusNode: focusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    decoration: InputDecoration(
                      counterText: "",
                      border: OutlineInputBorder(
                          borderSide: BorderSide.none
                      ),
                      filled: true,
                      fillColor: appBlack50,
                    ),
                    onChanged: (value) {
                      if (value.length == 1 && index < 3) {
                        // focusNodes[index + 1].requestFocus();
                        fillUpTo.value = index + 1;
                        // focusNodes[index].nextFocus();
                      } else {
                        code = "";
                        for (var c in controllers) {
                          code += c.text;
                        }
                        if (code.length == 4) print("fill: $code");
                      }
                    },
                    onEditingComplete: () {
                      code = "";
                      for (var c in controllers) {
                        code += c.text;
                      }
                      if (code.length == 4) print("fill 2: $code");
                      focusNodes[index].unfocus();
                    },
                  ),
                );
          }),
        ),
        Padding(
          padding: EdgeInsets.only(left: 18.w),
          child: Row(
              children: [
                RichText(
                  text: TextSpan(
                    // style: DefaultTextStyle.of(context).style,
                    children: [
                      TextSpan(
                        text: 'Resend code in ',
                        style: customTextStyle(fontSize: 14),
                      ),
                      TextSpan(
                        text: '48',
                        style: customTextStyle(color: Colors.blueAccent, fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      TextSpan(
                      text: 's',
                      style: customTextStyle(color: Colors.blueAccent, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                TextButton(onPressed: () {
                }, child: Text("Resend", style: TextStyle(color: Colors.grey))),
              ],
            ),
          )
      ],)
    );
  }
}
