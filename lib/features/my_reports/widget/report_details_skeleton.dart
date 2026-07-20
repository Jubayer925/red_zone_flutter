import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportDetailsSkeleton extends StatelessWidget {
  const ReportDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),

            /// Main Image Placeholder
            Container(
              height: 200.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),

            SizedBox(height: 10.h),

            /// Slider Dots Placeholder
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                    (index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 3.w),
                  height: 6.h,
                  width: 6.w,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),

            SizedBox(height: 12.h),

            /// Small Images Row Placeholder
            Row(
              children: List.generate(
                4,
                    (index) => Container(
                  margin: EdgeInsets.only(right: 8.w),
                  height: 45.h,
                  width: 45.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20.h),

            /// Date/Time Row Placeholder
            Row(
              children: [
                _buildBox(height: 16.h, width: 80.w),
                SizedBox(width: 16.w),
                _buildBox(height: 16.h, width: 60.w),
              ],
            ),

            SizedBox(height: 20.h),

            /// Location Card Skeleton
            _buildSectionSkeleton(includeMap: true),

            /// Details Card Skeleton
            _buildSectionSkeleton(lines: 4),

            /// Police Report Skeleton
            _buildSectionSkeleton(lines: 1),

            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  /// Helper for generic text-like boxes
  Widget _buildBox({required double height, required double width}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.r),
      ),
    );
  }

  /// Helper to mimic your 'sectionCard' style
  Widget _buildSectionSkeleton({bool includeMap = false, int lines = 2}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBox(height: 18.h, width: 100.w), // Title
            SizedBox(height: 15.h),
            Column(
              children: List.generate(lines, (index) => Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildBox(height: 12.h, width: 80.w),
                    _buildBox(height: 12.h, width: 120.w),
                  ],
                ),
              )),
            ),
            if (includeMap) ...[
              SizedBox(height: 10.h),
              Container(
                height: 150.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}