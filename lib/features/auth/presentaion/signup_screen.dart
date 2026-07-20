import 'package:aj_business26/features/auth/controller/signup_controller.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:aj_business26/assets_helper/app_image.dart';
import 'package:get/get.dart';
import '../../../common_widgets/custom_button/custom_text_field.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';
import '../../../common_widgets/loading_dialogue.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  SignupController signupController = Get.put(SignupController());

  /// Controllers
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;
  late final TextEditingController passwordController;

  bool isLoading = false;
  bool obscurePassword = true;
  bool rememberMe = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  /// Validators
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    if (!value.contains("@")) {
      return "Enter valid email";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password required";
    }
    if (value.length < 6) {
      return "Minimum 6 characters";
    }
    return null;
  }

  void togglePasswordVisibility() {
    setState(() {
      obscurePassword = !obscurePassword;
    });
  }

  void toggleRememberMe(bool value) {
    setState(() {
      rememberMe = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          /// Background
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Logo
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
                      "Create an account",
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
                      "Create your account. Enter your email and password",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// Form Container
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// Full Name
                          const Text(
                            "Full Name",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          CustomTextField(
                            hintText: "Enter your full name",
                            controller: nameController,
                            textInputAction: TextInputAction.next,
                          ),

                          const SizedBox(height: 16),

                          /// Email
                          const Text(
                            "Email",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          CustomTextField(
                            hintText: "Enter your email",
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            validator: validateEmail,
                          ),

                          const SizedBox(height: 16),

                          /// Phone
                          const Text(
                            "Phone",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          CustomTextField(
                            hintText: "Enter your phone number",
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                          ),

                          const SizedBox(height: 16),

                          /// Password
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
                            controller: passwordController,
                            obscureText: obscurePassword,
                            textInputAction: TextInputAction.done,
                            suffixIcon: IconButton(
                              icon: Icon(
                                obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey[600],
                              ),
                              onPressed: togglePasswordVisibility,
                            ),
                            validator: validatePassword,
                          ),

                          const SizedBox(height: 16),

                          /// Checkbox
                          Row(
                            children: [
                              SizedBox(
                                height: 20,
                                width: 20,
                                child: Checkbox(
                                  value: rememberMe,
                                  onChanged: (value) {
                                    toggleRememberMe(value ?? false);
                                  },
                                  activeColor: const Color(0xFF33AF75),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  "I agree to terms & conditions and privacy policy",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          /// Button
                          SizedBox(
                            width: double.infinity,
                            child: CustomElevatedBtn(
                              onPressed: () async {

                                if (!_formKey.currentState!.validate()) return;

                                final value = rememberMe == true? '1' : '0' ;
                                signupController.email.value = emailController.text.toString();

                                setState(() {
                                  isLoading = true;
                                });

                                if(isLoading == true) { 
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (_) => const LoadingDialog(
                                      loadText: "Creating....",
                                    ),
                                  );
                                }

                                final success = await registerApiRxObj.register(
                                  password: passwordController.text.toString(),
                                  email: emailController.text.toString(),
                                  name: nameController.text.toString(),
                                  phone_number: phoneController.text.toString(),
                                  terms_and_conditions: value,
                                );


                                setState(() {
                                  isLoading = false;
                                });
                                
                                if (!mounted) return;
                                Navigator.of(context, rootNavigator: true).pop();
                                
                                if(success) {
                                  NavigationService.navigateTo(Routes.otpVerificationScreen);
                                }
                              },
                              btnTextName: "Create Account",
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
                                padding:
                                const EdgeInsets.symmetric(horizontal: 12),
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

                          /// Sign In
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Already have an account? ",
                                  style: TextStyle(fontSize: 14),
                                ),
                                TextButton(
                                  onPressed: () {
                                    NavigationService.navigateTo(
                                        Routes.loginScreen);
                                  },
                                  child: const Text(
                                    "Sign in",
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
  }
}
