import 'package:aj_business26/common_widgets/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../networks/api_acess.dart';

class HomeBottomSheet {
  static void show(
      BuildContext context,
      String image,
      String title,
      String date,
      String time,
      String items,
      String id,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 32, left: 20, right: 20),
          decoration: const ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x7F000000),
                blurRadius: 20,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(8),

                      child: CustomNetworkImage(imageUrl:  image, height: 90.h, width: 90.w, fit: BoxFit.cover,)),
                  SizedBox(width: 20.h,),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextFontStyle.textStyle14w500c242424.copyWith(
                          color: Color(0xff071431),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      Row(
                        children: [
                          Icon(Icons.calendar_month, size: 14, color: Color(0xff798090),),
                          SizedBox(width: 8.w,),
                          Text(
                            date,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextFontStyle.textStyle14w500c242424.copyWith(
                              color: Color(0xff798090),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          Icon(Icons.watch_later_outlined, size: 14, color: Color(0xff798090),),
                          SizedBox(width: 8.w,),
                          Text(
                            time,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextFontStyle.textStyle14w500c242424.copyWith(
                              color: Color(0xff798090),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),

                    ],
                  ))
                ],
              ),
              SizedBox(height: 20.h,),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(width: 1, color: Color(0xffF2F2F2))
                ),
                child: Padding(
                  padding:  EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Details",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),

                      SizedBox(height: 6.h),

                      Text(
                        items,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.h,),
              GestureDetector(
                onTap: () {
                  getMyReportDetailsRxObj.getReportDetails(id.toString());
                  NavigationService.navigateTo(Routes.reportDetailsScreen);
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric( vertical: 14),
                  decoration: ShapeDecoration(
                    color: const Color(0xFF33AF75) /* Brand-Color-Primary-Color */,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "View Full Details",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24.h,),
            ],
          ),
        );
      },
    );
  }
}