import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  Widget shimmerBox({double? height, double? width, double radius = 8}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 32.h),

              /// Profile Image
              shimmerBox(height: 100.h, width: 100.w, radius: 50),

              SizedBox(height: 12.h),

              /// Name
              shimmerBox(height: 16.h, width: 140.w),

              SizedBox(height: 8.h),

              /// Email
              shimmerBox(height: 14.h, width: 200.w),

              SizedBox(height: 40.h),

              /// Total Reports Card
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    shimmerBox(height: 16.h, width: 120.w),
                    shimmerBox(height: 16.h, width: 30.w),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              /// Profile Items List (dummy shimmer rows)
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                    child: Row(
                      children: [
                        shimmerBox(height: 24.h, width: 24.w, radius: 6),
                        SizedBox(width: 12.w),
                        shimmerBox(height: 14.h, width: 180.w),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}