import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomElevatedBtn extends StatelessWidget {
  final VoidCallback? onPressed;
  final String btnTextName;
  final double? width;
  final double? height;
  final TextStyle? textStyle;
  final String? suffixSvg;

  const CustomElevatedBtn({
    super.key,
    required this.onPressed,
    required this.btnTextName,
    this.width,
    this.height,
    this.textStyle,
    this.suffixSvg,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 45.h,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 14.h,
        ),
        decoration: ShapeDecoration(
          color: const Color(0xFF33AF75),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999.r),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              btnTextName,
              textAlign: TextAlign.center,
              style: textStyle ??
                  TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                    fontFamily: 'Inter',
                  ),
            ),

            if (suffixSvg != null) ...[
              SizedBox(width: 10.w),
              SvgPicture.asset(
                suffixSvg!,
                width: 16.w,
                height: 16.h,
                color: Colors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
