import 'package:flutter/material.dart';
import 'package:aj_business26/assets_helper/app_image.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({Key? key}) : super(key: key);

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
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const Spacer(),
                  Center(
                    child: Image.asset(
                      AppImages.successImage,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: CustomElevatedBtn(
                      onPressed: () {
                        NavigationService.navigateToUntilReplacement(
                          Routes.homeScreen,
                        );
                      },
                      btnTextName: 'Go To Home',
                    ),
                  ),
                  const SizedBox(height: 250),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
