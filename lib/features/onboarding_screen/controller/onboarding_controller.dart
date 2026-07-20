import 'package:aj_business26/constants/app_constants.dart';
import 'package:aj_business26/helpers/di.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../assets_helper/app_image.dart';

class OnboardController extends GetxController {
  final PageController pageController = PageController();
  var currentPage = 0.obs;

  final List<String> images = [
    AppImages.onboarding1,
    AppImages.onboarding2,
    AppImages.onboarding3,
  ];

  @override
  void onInit() {
    appData.write(kKeyIsFirstTime, false);
    super.onInit();
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < images.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
