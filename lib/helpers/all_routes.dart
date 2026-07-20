import 'dart:io';
import 'package:aj_business26/features/my_reports/view/report_details_screen.dart';
import 'package:aj_business26/features/new_report/screen/new_report1_screen.dart';
import 'package:aj_business26/features/new_report/screen/report2_screen.dart';
import 'package:aj_business26/features/new_report/screen/report3_screen.dart';
import 'package:aj_business26/features/new_report/screen/report4_screen.dart';
import 'package:aj_business26/features/profile/screen/change_password_screen.dart';
import 'package:aj_business26/features/profile/screen/edit_information_screen.dart';
import 'package:flutter/cupertino.dart';

import 'package:aj_business26/features/auth/presentaion/otp_verification_screen.dart';
import 'package:aj_business26/features/auth/presentaion/password_verification_screen.dart';
import 'package:aj_business26/features/auth/presentaion/signup_screen.dart';
import 'package:aj_business26/features/auth/presentaion/set_new_password_screen.dart';
import 'package:aj_business26/features/auth/presentaion/success_screen.dart';
import 'package:aj_business26/features/auth/presentaion/signup_success_screen.dart';
import 'package:aj_business26/features/auth/presentaion/forgot_password_screen.dart';
import 'package:aj_business26/features/auth/presentaion/login_screen.dart';

import '../features/bottom_nav/screen/bottom_nav_screen.dart';
import '../features/home_screen/presentation/home_screen.dart';

final class Routes {
  Routes._();

  /// ================== Auth ==================
  static const String loginScreen = '/loginScreen';
  static const String signupScreen = '/signupScreen';
  static const String otpVerificationScreen = '/otpVerificationScreen';
  static const String forgotPasswordScreen = '/forgotPasswordScreen';
  static const String passwordVerificationScreen = '/passwordVerificationScreen';
  static const String setNewPasswordScreen = '/setNewPasswordScreen';
  static const String successScreen = '/successScreen';
  static const String signupSuccessScreen = '/signupSuccessScreen';

  /// Alias (if needed anywhere else)
  static const String SetNewPasswordScreen = '/setNewPasswordScreen';
  static const String editInformationScreen = '/editInformationScreen';
  static const String reportDetailsScreen = '/reportDetailsScreen';
  static const String newReport1Screen = '/newReport1Screen';
  static const String newReport2Screen = '/newReport2Screen';
  static const String newReport3Screen = '/newReport3Screen';
  static const String newReport4Screen = '/newReport4Screen';

  /// ================== Main ==================
  static const String bottomNav = '/bottomNavigationBar';
  static const String homeScreen = '/homeScreen';
  static const String changePasswordScreen = '/changePasswordScreen';
}

final class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {

    /// ========================== Auth ==================== ///

      case Routes.loginScreen:
        return _buildRoute(
          settings,
          LoginScreen(),
        );

      case Routes.signupScreen:
        return _buildRoute(
          settings,
          SignupScreen(),
        );

      case Routes.otpVerificationScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        final phoneNumber = args?['phoneNumber'] ?? '';
        return _buildRoute(
          settings,
          OtpVerificationScreen(phoneNumber: phoneNumber),
        );

      case Routes.forgotPasswordScreen:
        return _buildRoute(
          settings,
          const ForgotPasswordScreen(),
        );

      case Routes.passwordVerificationScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        final email = args?['email'] ?? '';
        return _buildRoute(
          settings,
          PasswordVerificationScreen(email: email),
        );

      case Routes.setNewPasswordScreen:
        return _buildRoute(
          settings,
          const SetNewPasswordScreen(),
        );

      case Routes.successScreen:
        return _buildRoute(
          settings,
          const SuccessScreen(),
        );

      case Routes.signupSuccessScreen:
        return _buildRoute(
          settings,
          const SignupSuccessScreen(),
        );

    /// ========================== Main ==================== ///

      case Routes.bottomNav:
        return _buildRoute(
          settings,
          const BottomNav(),
        );

      case Routes.homeScreen:
        return _buildRoute(
          settings,
          const HomeScreen(),
        );

      case Routes.changePasswordScreen:
        return _buildRoute(
          settings,
          const ChangePasswordScreen(),
        );

      case Routes.editInformationScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        final email = args?['email'] ?? '';
        final name = args?['name'] ?? '';
        final phone = args?['phone'] ?? '';
        final image = args?['image'] ?? '';
        return _buildRoute(
          settings,
           EditInformationScreen(
            name: name,
             email: email,
             phone: phone,
             image: image,
          ),
        );

      case Routes.reportDetailsScreen:
        return _buildRoute(
          settings,
          const ReportDetailsScreen(),
        );

      case Routes.newReport1Screen:
        return _buildRoute(
          settings,
          const NewReport1Screen(),
        );

      case Routes.newReport2Screen:
        return _buildRoute(
          settings,
          const NewReport2Screen(),
        );

      case Routes.newReport3Screen:
        return _buildRoute(
          settings,
          const NewReport3Screen(),
        );

      case Routes.newReport4Screen:
        return _buildRoute(
          settings,
          const NewReport4Screen(),
        );



      default:
        return null;
    }
  }

  /// Common Route Builder
  static Route _buildRoute(RouteSettings settings, Widget widget) {
    if (Platform.isAndroid) {
      return _FadedTransitionRoute(
        widget: widget,
        settings: settings,
      );
    } else {
      return CupertinoPageRoute(
        builder: (_) => widget,
        settings: settings,
      );
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;

  @override
  final RouteSettings settings;

  _FadedTransitionRoute({
    required this.widget,
    required this.settings,
  }) : super(
    settings: settings,
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: const Duration(milliseconds: 200),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        ),
        child: child,
      );
    },
  );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: child,
        );
      },
      child: widget,
    );
  }
}