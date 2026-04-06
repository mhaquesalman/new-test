import 'package:davsingh/config/colors.dart';
import 'package:davsingh/config/utils.dart';
import 'package:davsingh/presentation/common_widgets/custom_date_picker.dart';
import 'package:davsingh/presentation/common_widgets/custom_elevated.dart';
import 'package:davsingh/presentation/common_widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvitationScreen extends StatefulWidget {
  const InvitationScreen({super.key});

  @override
  State<InvitationScreen> createState() => _InvitationScreenState();
}

class _InvitationScreenState extends State<InvitationScreen> {
  TextEditingController childNameController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  List<Widget> children = [];


  @override
  void initState() {
    children.add(childWidget());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, scrolledUnderElevation: 0,),
      body: SafeArea(
        child: ListView(
          children: [
            verticalSpace(5),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text("Add Your Child", style: customTextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
            ),
            verticalSpace(20),
            ...children,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text("Have another children?", style: customTextStyle(fontSize: 15),),
            ),
            verticalSpace(15),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              width: double.infinity,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    side: BorderSide(color: appOutlines)
                ),
              ),
              child: TextButton.icon(onPressed: () {
                if (children.length > 3) return;
                setState(() {
                  children.add(childWidget());
                });
              }, label: Text("Add", style: customTextStyle(),),
                icon: Icon(Icons.add),),
            ),
            verticalSpace(30),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text("Invite co-parent", style: customTextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
            ),
            verticalSpace(20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text("Email", style: customTextStyle(fontSize: 15),),
            ),
            CustomTextField(controller: childNameController, hint: "Jhon"),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 18.h),
              child: CustomElevated(onPress: () {}, label: "Send Invitation"),
            )
          ],
        ),
      ),
    );
  }

  Widget childWidget() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Text("Child Name", style: customTextStyle(fontSize: 14),),
        ),
        CustomTextField(controller: childNameController, hint: "Jhon"),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Text("Date of Birth", style: customTextStyle(fontSize: 14),),
        ),
        verticalSpace(10),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            children: [
              Expanded(
                child: CustomDatePicker(
                    onChange: (date) {
                      selectedDate = date;
                      print("Date: $selectedDate");
                   }),
              ),
              horizontalSpace(15),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        side: BorderSide(color: appOutlines)
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt_outlined),
                      horizontalSpace(5),
                      Text("Upload", style: customTextStyle(),)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        verticalSpace(15)
      ],
    );
  }
}
