import 'package:aj_business26/assets_helper/app_image.dart';
import 'package:aj_business26/helpers/all_routes.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../assets_helper/app_fonts.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';

class CustomDialogBox extends StatelessWidget {

  const CustomDialogBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppImages.scssImg, height: 132.h, width: 194.w,),
            SizedBox(height: 24.h,),
            Text(
              "Report Submitted",
              style: TextFontStyle.textStyle14w500c242424
                  .copyWith(
                color: const Color(0xff33AF75),
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 16.h,),
            Text(
              "Thank you for helping the community stay safe",
              textAlign: TextAlign.center,
              style: TextFontStyle.textStyle14w500c242424
                  .copyWith(
                color: const Color(0xff848484),
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 32.h,),
            SizedBox(
              width: double.infinity,
              child: CustomElevatedBtn(
                onPressed: () {
                  NavigationService.navigateTo(Routes.bottomNav);
                },
                btnTextName: "Go To Home",
              ),
            ),
          ],
        ),
      ),
    );
  }
}