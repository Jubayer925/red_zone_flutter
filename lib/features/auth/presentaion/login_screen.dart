import 'package:aj_business26/common_widgets/loading_dialogue.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aj_business26/assets_helper/app_image.dart';
import '../../../common_widgets/custom_button/custom_text_field.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';
import '../../../common_widgets/custom_button/social_field.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../controller/login_controller.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final LoginController controller = Get.put(LoginController());
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (_) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          body: Stack(
            children: [
              /// Full Screen Background
              Positioned.fill(
                child: Image.asset(
                  AppImages.appBackground,
                  fit: BoxFit.cover,
                ),
              ),

              /// Main Content
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    /// Top Logo
                    Image.asset(
                      AppImages.appLogo,
                      height: 240,
                      width: 120,
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          "Let's login into your account first",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    /// Centered White Container with Form
                    Center(
                      child: Container(
                        width: 440,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(32),
                            topRight: Radius.circular(32),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.only(
                          top: 32,
                          right: 20,
                          bottom: 48,
                          left: 20,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Email address",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  CustomTextField(
                                    hintText: "Enter your email address",
                                    controller: controller.emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    validator: controller.validateEmail,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              /// Password Field
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Password",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  CustomTextField(
                                    hintText: "Enter your password",
                                    controller: controller.passwordController,
                                    obscureText: controller.obscurePassword,
                                    textInputAction: TextInputAction.done,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        controller.obscurePassword
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: Colors.grey[600],
                                      ),
                                      onPressed:
                                          controller.togglePasswordVisibility,
                                    ),
                                    validator: controller.validatePassword,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              /// Remember Me + Forgot Password
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: Checkbox(
                                          value: controller.rememberMe,
                                          onChanged: (value) {
                                            controller.toggleRememberMe(
                                                value ?? false);
                                          },
                                          activeColor:
                                              const Color(0xFF33AF75),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Text(
                                        "Remember me",
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      NavigationService.navigateTo(
                                          Routes.forgotPasswordScreen);
                                    },
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: const Size(0, 0),
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: const Text(
                                      "Forgot password",
                                      style: TextStyle(
                                        color: Color(0xFFE74C3C),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),

                              /// Login Button
                              SizedBox(
                                width: double.infinity,
                                child: CustomElevatedBtn(
                                  onPressed: () async {
                                    if (!_formKey.currentState!.validate()) return;

                                    setState(() {
                                      isLoading = true;
                                    });

                                    if(isLoading == true) { showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (_) => const LoadingDialog(
                                        loadText: "Log in....",
                                      ),
                                    );
                                    }

                                    final success = await logInApiRxObj.logIn(
                                        password: controller.passwordController.text.toString(),
                                        email: controller.emailController.text.toString(),);


                                    setState(() {
                                      isLoading = false;
                                    });
                                    Navigator.of(context, rootNavigator: true).pop();
                                    if(success) {
                                      NavigationService.navigateTo(Routes.bottomNav);
                                    }


                                  },
                                  btnTextName: "Log In",
                                ),
                              ),
                              const SizedBox(height: 20),

                              Row(
                                children: [
                                  const Expanded(
                                    child: Divider(
                                      color: Colors.grey,
                                      thickness: 0.8,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Text(
                                      "Or",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  const Expanded(
                                    child: Divider(
                                      color: Colors.grey,
                                      thickness: 0.8,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),

                              /// Google Login Button
                              SocialField(
                                label: "Continue with Google",
                                assetIcon: AppImages.googleIcon,
                                onPressed: () {
                                  controller.loginWithGoogle(context);
                                },
                              ),
                              const SizedBox(height: 12),

                              /// Apple Login Button
                              SocialField(
                                label: "Continue with Apple",
                                assetIcon: AppImages.appleIcon,
                                onPressed: () {
                                  controller.loginWithApple(context);
                                },
                              ),
                              const SizedBox(height: 24),

                              /// Sign Up Section
                              Center(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text(
                                      "Don't have an account? ",
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        NavigationService.navigateTo(
                                            Routes.signupScreen);
                                      },
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: const Size(0, 0),
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: const Text(
                                        "Sign up",
                                        style: TextStyle(
                                          color: Color(0xFF33AF75),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
