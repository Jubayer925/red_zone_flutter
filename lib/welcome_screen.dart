
import 'package:flutter/material.dart';

import 'assets_helper/app_colors.dart';
import 'assets_helper/app_image.dart';


class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    // show onboarding after a short delay
    // Future.delayed(const Duration(seconds: 3), () {
    //   if (!mounted) return;
    //   Navigator.of(context).pushReplacement(
    //     MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    //   );
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SizedBox.expand(
        child: Stack(
          children: [
            Image.asset(
              AppImages.splash,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}