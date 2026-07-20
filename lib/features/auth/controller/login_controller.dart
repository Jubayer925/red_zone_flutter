import 'package:flutter/material.dart';
import 'package:get/get.dart';


class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// States
  bool obscurePassword = true;
  bool rememberMe = false;

  /// Toggle Password Visibility
  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    update();
  }

  /// Toggle Remember Me
  void toggleRememberMe(bool value) {
    rememberMe = value;
    update();
  }

  /// Email Validation
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }
    if (!value.contains('@')) {
      return "Invalid email format";
    }
    return null;
  }

  /// Password Validation
  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) {
      return "Password too short";
    }
    return null;
  }


  /// Forgot Password
  void forgotPassword(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Forgot password tapped")),
    );
  }

  /// Google Login
  void loginWithGoogle(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Google login tapped")),
    );
  }

  /// Apple Login
  void loginWithApple(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Apple login tapped")),
    );
  }

  /// Signup
  void goToSignup(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Sign up tapped")),
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
