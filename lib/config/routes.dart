import 'package:davsingh/presentation/invitation/invitation_screen.dart';
import 'package:davsingh/presentation/onboarding/onboarding_screen.dart';
import 'package:davsingh/presentation/otp/otp_screen.dart';
import 'package:davsingh/presentation/sign_in/sign_in.dart';
import 'package:davsingh/presentation/sign_up/sign_up.dart';
import 'package:davsingh/presentation/welcome/welcome_screen.dart';
import 'package:flutter/material.dart';


class AppRoutes {
  static const String welcome = '/';
  static const String onBoarding = '/onboarding';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String otp = '/otp';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String invitation = '/invitation';

}


Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.welcome:
      return MaterialPageRoute(
        builder: (_) => WelcomeScreen(),
        settings: settings,
      );
    case AppRoutes.onBoarding:
      return MaterialPageRoute(
          builder: (_) => OnboardingScreen()
      );
    case AppRoutes.signIn:
      return MaterialPageRoute(
          builder: (_) => SignIn(),
          settings: settings
      );
    case AppRoutes.signUp:
      return MaterialPageRoute(
          builder: (_) => SignUp(),
          settings: settings
      );
    case AppRoutes.otp:
      return MaterialPageRoute(
          builder: (_) => OtpScreen(),
          settings: settings
      );
    case AppRoutes.invitation:
      return MaterialPageRoute(
          builder: (_) => InvitationScreen(),
          settings: settings
      );
    // case AppRoutes.forgotPassword:
    //   return MaterialPageRoute(
    //       builder: (_) => ForgotPassword(),
    //       settings: settings
    //   );
    // case AppRoutes.otp:
    //   return MaterialPageRoute(
    //       builder: (_) => OtpVerifyScreen(),
    //       settings: settings
    //   );
    // case AppRoutes.resetPassword:
    //   return MaterialPageRoute(
    //       builder: (_) => ResetPassword(),
    //       settings: settings
    //   );
    // case AppRoutes.signIn:
    //   final args = settings.arguments as Map<String, dynamic>?;
    //   return MaterialPageRoute(
    //     builder: (_) => SignInScreen(
    //       initialEmail: args?['email'] ?? '',
    //       fromScreen: args?['from'] ?? '',
    //     ),
    //     settings: settings,
    //   );
    default:
    // Handle unknown routes
      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(
            child: Text('Page not found'),
          ),
        ),
        settings: settings,
      );
  }
}