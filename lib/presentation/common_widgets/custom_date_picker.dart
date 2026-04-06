import 'package:davsingh/config/colors.dart';
import 'package:davsingh/config/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDatePicker extends StatefulWidget {
  final Function(DateTime) onChange;
  const CustomDatePicker({super.key, required this.onChange});

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  DateTime date = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
              side: BorderSide(color: appOutlines)
          )),
      child: InkWell(
        onTap: () async {
          final picked = await showDatePicker(
              context: context,
              initialDate: date,
              firstDate: DateTime(2025),
              lastDate: DateTime(2026),
              builder: (ctx, child) {
                return Theme(
                    data: Theme.of(ctx).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: appPrimary, // Selected date background color
                        onPrimary: appTextColor,    // Selected date text color
                        surface: Colors.white, // Calendar background color
                        onSurface: appTextColor2,    // Calendar text color
                      ),
                      textButtonTheme: TextButtonThemeData(
                          style: TextButton.styleFrom(
                            textStyle: customTextStyle(fontSize: 14),
                            foregroundColor: appTextColor, // action button text color
                          )
                      ),
                      datePickerTheme: DatePickerThemeData(
                        dayShape: WidgetStatePropertyAll(
                          CircleBorder(
                            side: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    child: child!);
              }
          );
          if (picked != null) {
            setState(() {
              date = picked;
            });
            widget.onChange(picked);
          }
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined),
                  horizontalSpace(8),
                  Text(
                    '${date.day.toString().padLeft(2, "0")}/${date.month}/${date.year}',
                    style: customTextStyle(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
