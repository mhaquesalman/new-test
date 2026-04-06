import 'package:davsingh/config/routes.dart';
import 'package:davsingh/presentation/onboarding/onboarding_screen.dart';
import 'package:davsingh/presentation/sign_in/sign_in.dart';
import 'package:davsingh/presentation/welcome/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: AppRoutes.invitation,
        onGenerateRoute: generateRoute,
      ),
    );
  }
}

