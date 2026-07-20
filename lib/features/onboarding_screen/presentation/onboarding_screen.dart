import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';
import '../../../assets_helper/app_colors.dart';
import '../../../constants/app_constants.dart';
import '../../../helpers/di.dart';
import '../../auth/presentaion/login_screen.dart';
import '../controller/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    appData.write(kKeyIsFirstTime, false);
    final controller = Get.put(OnboardController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final img in controller.images) {
        precacheImage(AssetImage(img), context);
      }
    });

    return Scaffold(
      body: Stack(
        children: [
          /// Background Image Slider
          PageView.builder(
            controller: controller.pageController,
            itemCount: controller.images.length,
            onPageChanged: controller.onPageChanged,
            itemBuilder: (context, index) {
              return SizedBox.expand(
                child: Image.asset(
                  controller.images[index],
                  fit: BoxFit.cover,
                ),
              );
            },
          ),

          /// Bottom Area (Dots + Button)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 20.h,
                ),
                child: Obx(() {
                  final index = controller.currentPage.value;
                  final isLast = index == controller.images.length - 1;

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// Pagination Dots (now just above button)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          controller.images.length,
                          (i) {
                            final isSelected = i == index;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              width: isSelected ? 18.w : 6.w,
                              height: 6.h,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.buttonColor
                                    : const Color(0xffCFCFCF),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 16.h),

                      /// Button
                      CustomElevatedBtn(
                        onPressed: isLast
                            ? () => Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (_) => LoginScreen(),
                                  ),
                                )
                            : controller.nextPage,
                        btnTextName: isLast ? 'Get Started' : 'Continue',
                        width: double.infinity,
                        height: 48.h,
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),

          /// Skip Button
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Align(
                alignment: Alignment.topRight,
                child: Obx(() {
                  final isLast = controller.currentPage.value ==
                      controller.images.length - 1;

                  return Visibility(
                    visible: !isLast,
                    child: TextButton(
                      onPressed: () {
                        Get.to(LoginScreen());
                      },
                      child: Text(
                        'Skip',
                        style: TextFontStyle
                            .textStyle16w700primaryColor2JosefinSans
                            .copyWith(
                          fontSize: 16.sp,
                          color: AppColors.c000000,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
