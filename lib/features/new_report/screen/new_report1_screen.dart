import 'dart:io';

import 'package:aj_business26/features/new_report/controller/new_report_controller.dart';
import 'package:aj_business26/helpers/all_routes.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/title_bar.dart';
import '../widget/upload_container.dart';
import 'package:get/get.dart';

class NewReport1Screen extends StatefulWidget {
  const NewReport1Screen({super.key});

  @override
  State<NewReport1Screen> createState() => _NewReport1ScreenState();
}

final NewReportController controller = Get.put(NewReportController());

class _NewReport1ScreenState extends State<NewReport1Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Image.asset(
            AppImages.appBackground,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Column(
              children: [

                SizedBox(height: 10.h),

                CustomAppBackTitleBar(
                  title: "Report Theft",
                  isBack: true,
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          SizedBox(height: 24.h),

                          Image.asset(
                            AppImages.progress1Screen,
                            height: 65.h,
                            width: double.infinity,
                          ),

                          SizedBox(height: 48.h),

                          Text(
                            "Add Photos",
                            style: TextFontStyle.textStyle14w500c242424.copyWith(
                              color: const Color(0xff071431),
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          Text(
                            "Take a clear photo of the theft scene or missing equipment",
                            style: TextFontStyle.textStyle14w500c242424.copyWith(
                              color: const Color(0xff5B6477),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          SizedBox(height: 12.h),

                          UploadContainer(
                            onTap: () {
                              controller.pickImages();
                            },
                          ),

                          SizedBox(height: 16.h),

                          /// Selected Images Grid
                          Obx(() {
                            if (controller.images.isEmpty) {
                              return const SizedBox();
                            }

                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.images.length,
                              gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 5,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 1,
                              ),
                              itemBuilder: (context, index) {
                                return Stack(
                                  children: [

                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.file(
                                        File(controller.images[index].path),
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                      ),
                                    ),

                                    Positioned(
                                      top: 4,
                                      right: 4,
                                      child: GestureDetector(
                                        onTap: () {
                                          controller.removeImage(index);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: const BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.close,
                                            size: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          }),

                          SizedBox(height: 50.h),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              Text(
                                "Cancel",
                                style: TextFontStyle.textStyle14w500c242424.copyWith(
                                  color: const Color(0xff5B6477),
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              GestureDetector(
                                onTap: () {
                                  NavigationService.navigateTo(Routes.newReport2Screen);
                                },
                                child: Image.asset(
                                  AppImages.nextButton,
                                  height: 56.h,
                                  width: 132.w,
                                ),
                              )
                            ],
                          ),

                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}