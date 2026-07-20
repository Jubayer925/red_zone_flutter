import 'package:aj_business26/assets_helper/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../assets_helper/app_fonts.dart';


class UploadContainer extends StatelessWidget {
  final VoidCallback onTap;
  const UploadContainer({
    super.key, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 200.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xff33AF75).withValues(alpha: 0.10),
          border: Border.all(width: 1, color: Color(0xff33AF75)),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Padding(
          padding:  EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppIcons.uploadIcon, height: 48.h, width: 48.w,),
              SizedBox(height: 20.h,),
              Text(
                "Upload Photo",
                style: TextFontStyle.textStyle14w500c242424.copyWith(
                  color: Color(0xff071431),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 4.h,),
              Text(
                "PNG or JPG (max. 800x400px)",
                style: TextFontStyle.textStyle14w500c242424.copyWith(
                  color: Color(0xff798090),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 16.h,),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                decoration: ShapeDecoration(
                  color: const Color(0xFF33AF75) /* Brand-Color-Primary-Color */,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Text(
                        "Upload",
                        style: TextFontStyle.textStyle14w500c242424.copyWith(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}