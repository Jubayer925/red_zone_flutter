import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ReportListShimmer extends StatelessWidget {
  const ReportListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: 6,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [

                    /// image skeleton
                    Container(
                      height: 90.h,
                      width: 90.w,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),

                    SizedBox(width: 20.w),

                    /// text skeleton
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// title
                          Container(
                            height: 16.h,
                            width: double.infinity,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 10.h),

                          Container(
                            height: 16.h,
                            width: 200.w,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 12.h),

                          /// date
                          Row(
                            children: [
                              Container(
                                height: 14.h,
                                width: 14.w,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 8.w),
                              Container(
                                height: 14.h,
                                width: 120.w,
                                color: Colors.grey,
                              ),
                            ],
                          ),

                          SizedBox(height: 8.h),

                          /// time
                          Row(
                            children: [
                              Container(
                                height: 14.h,
                                width: 14.w,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 8.w),
                              Container(
                                height: 14.h,
                                width: 80.w,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}