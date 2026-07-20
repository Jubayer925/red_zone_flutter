import 'package:aj_business26/assets_helper/app_fonts.dart';
import 'package:aj_business26/assets_helper/app_icons.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';


class CustomAppBackTitleBar extends StatelessWidget {
  final String title;
  final VoidCallback? onCallBack;
  final dynamic padding;
  final bool? isBack;

  const CustomAppBackTitleBar({
    super.key, required this.title, this.onCallBack, this.padding = 20.0, this.isBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          isBack == true ? Transform(
            alignment: Alignment.center,
            transform: Matrix4.rotationY(3.1416),
            child: GestureDetector(
              onTap: onCallBack ?? () {
                NavigationService.goBack();
              },
              child: SvgPicture.asset(
                AppIcons.rightArrow,
                height: 24.h,
                width: 24.w,
              ),
            ),
          ) : SizedBox(height: 24.h, width: 24.w,),
          Text(title, style: TextFontStyle.textStyle14w500c242424.copyWith(
              color: Color(0xff071431),
              fontSize: 20.sp,
              fontWeight: FontWeight.w500
          ),),
          SizedBox(height: 24.h, width: 24.w,)
        ],
      ),
    );
  }
}