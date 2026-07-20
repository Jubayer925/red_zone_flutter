import 'package:flutter/material.dart';
import 'package:aj_business26/assets_helper/app_image.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class SignupSuccessScreen extends StatefulWidget {
  const SignupSuccessScreen({Key? key}) : super(key: key);

  @override
  State<SignupSuccessScreen> createState() => _SignupSuccessScreenState();
}

class _SignupSuccessScreenState extends State<SignupSuccessScreen> {
  bool _subscribeToUpdates = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppImages.appBackground,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Success Image
                            Image.asset(
                              AppImages.signupSuccess,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: 24),

                            // Email Opt-in Card
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.95),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.grey.withValues(alpha: 0.2),
                                  width: 1,
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Checkbox(
                                    value: _subscribeToUpdates,
                                    activeColor:
                                        const Color(0xFF33AF75),
                                    onChanged: (value) {
                                      setState(() {
                                        _subscribeToUpdates =
                                            value ?? true;
                                      });
                                    },
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.only(
                                            top: 8,
                                            right: 8,
                                          ),
                                      child: const Text(
                                        "I'd like to receive updates, discount codes, and special offers by email",
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          height: 1.4,
                                        ),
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

                  // Bottom Buttons Section
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24, top: 24),
                    child: Column(
                      children: [
                        // Finish Sign Up Button
                        SizedBox(
                          width: double.infinity,
                          child: CustomElevatedBtn(
                            onPressed: () {
                              NavigationService
                                  .navigateToUntilReplacement(
                                Routes.loginScreen,
                              );
                            },
                            btnTextName: 'Finish Sign Up',
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Skip for Now Button
                        TextButton(
                          onPressed: () {
                            NavigationService
                                .navigateToUntilReplacement(
                              Routes.bottomNav,
                            );
                          },
                          child: const Text(
                            'Skip for now',
                            style: TextStyle(
                              color: Color(0xFF919191),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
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
        ],
      ),
    );
  }
}
