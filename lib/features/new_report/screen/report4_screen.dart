import 'dart:io';

import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/title_bar.dart';
import '../controller/new_report_controller.dart';
import '../widget/submitted_success_dialogue.dart';

class NewReport4Screen extends StatefulWidget {
  const NewReport4Screen({super.key});

  @override
  State<NewReport4Screen> createState() => _NewReport4ScreenState();
}

final NewReportController controller = Get.find<NewReportController>();

class _NewReport4ScreenState extends State<NewReport4Screen> {
  bool confirmPolicy = false;

  Widget sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xffE7E7E7)),
      ),
      child: child,
    );
  }

  Widget sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextFontStyle.textStyle14w500c242424.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          "Edit",
          style: TextStyle(
            color: const Color(0xff33AF75),
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background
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
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24.h),

                        /// Progress
                        Image.asset(
                          AppImages.progress4Screen,
                          height: 65.h,
                          width: double.infinity,
                        ),
                        SizedBox(height: 24.h),

                        Text(
                          "Review Your Report",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "Please check all details before submitting",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            fontSize: 12.sp,
                            color: const Color(0xff798090),
                          ),
                        ),
                        SizedBox(height: 20.h),

                        /// Photos
                        sectionCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sectionTitle("Photos"),
                              SizedBox(height: 12.h),
                              Obx(() {
                                if (controller.images.isEmpty) {
                                  return Text(
                                    "No images selected",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.grey,
                                    ),
                                  );
                                }

                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: List.generate(
                                      controller.images.length,
                                          (index) => Stack(
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(right: 8.w),
                                            child: Image.file(
                                              File(controller.images[index].path),
                                              height: 60.h,
                                              width: 60.w,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Positioned(
                                            top: -5,
                                            right: -5,
                                            child: GestureDetector(
                                              onTap: () {
                                                controller.removeImage(index);
                                              },
                                              child: const CircleAvatar(
                                                radius: 10,
                                                backgroundColor: Colors.red,
                                                child: Icon(Icons.close, size: 12, color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),

                        /// Location (optional)
                        sectionCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sectionTitle("Location"),
                              SizedBox(height: 12.h),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                               child: ClipRRect(
                                 borderRadius: BorderRadius.circular(12.r),
                                 child: SizedBox(
                                   height: 150.h,
                                   width: double.infinity,
                                   child: GoogleMap(
                                     initialCameraPosition: CameraPosition(
                                       target: LatLng(
                                         double.tryParse(controller.lat.value ) ?? 0.0,
                                         double.tryParse(controller.long.value ) ?? 0.0,
                                       ),
                                       zoom: 15,
                                     ),

                                     gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                                       Factory<OneSequenceGestureRecognizer>(
                                             () => EagerGestureRecognizer(),
                                       ),
                                     },

                                     markers: {
                                       Marker(
                                         markerId: const MarkerId("location"),
                                         position: LatLng(double.tryParse(controller.lat.value ) ?? 0.0,
                                           double.tryParse(controller.long.value ) ?? 0.0,
                                         ),
                                       ),
                                     },
                                     zoomGesturesEnabled: true,
                                     scrollGesturesEnabled: true,
                                     tiltGesturesEnabled: false,
                                     rotateGesturesEnabled: false,

                                     zoomControlsEnabled: true,
                                     myLocationButtonEnabled: false,
                                   ),
                                 ),
                               ),
                              ),
                              SizedBox(height: 12.h),
                              Obx(() => Text(
                                "${controller.locationName.value}",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: const Color(0xff5B6477),
                                ),
                              )),
                            ],
                          ),
                        ),

                        /// Details
                        sectionCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sectionTitle("Details"),
                              SizedBox(height: 12.h),

                              Text("Items Stolen", style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
                              Obx(() => Text(controller.whatWasStolen.value, style: TextStyle(fontSize: 12.sp, color: const Color(0xff798090)))),

                              SizedBox(height: 10.h),
                              Text("Estimated Value", style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
                              Obx(() => Text(controller.estimatedValue.value, style: TextStyle(fontSize: 12.sp, color: const Color(0xff798090)))),

                              SizedBox(height: 10.h),
                              Text("Date & Time", style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
                              Obx(() => Text(
                                  "${controller.stolenDate.value} (${controller.stolenTime.value})",
                                  style: TextStyle(fontSize: 12.sp, color: const Color(0xff798090)))),

                              SizedBox(height: 10.h),
                              Text("Additional Information", style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
                              Obx(() => Text(controller.additionalInfo.value, style: TextStyle(fontSize: 12.sp, color: const Color(0xff798090)))),
                            ],
                          ),
                        ),

                        /// Police Report
                        sectionCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sectionTitle("Police Report"),
                              SizedBox(height: 10.h),
                              Text("Crime Reference Number", style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
                              SizedBox(height: 6.h),
                              Obx(() => Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xffF4F4F4),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Text(controller.crimeRef .value, style: TextStyle(fontSize: 12.sp, color: const Color(0xff798090))),
                              )),
                            ],
                          ),
                        ),

                        /// Privacy box
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xffFFF6E5),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: const Color(0xffF2D49B)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.lock_outline, color: Color(0xffF5A623)),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Text(
                                  "Your report will be visible to the community. Personal details are kept private.",
                                  style: TextStyle(fontSize: 12.sp, color: const Color(0xff8A6D3B)),
                                ),
                              )
                            ],
                          ),
                        ),

                        SizedBox(height: 16.h),

                        /// Confirm checkbox
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: confirmPolicy,
                              activeColor: const Color(0xff33AF75),
                              onChanged: (value) {
                                setState(() {
                                  confirmPolicy = value!;
                                });
                              },
                            ),
                            Expanded(
                              child: Text(
                                "I confirm this information is accurate and I have read the privacy policy",
                                style: TextStyle(fontSize: 12.sp, color: const Color(0xff5B6477)),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20.h),

                        /// Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Cancel",
                              style: TextFontStyle.textStyle14w500c242424.copyWith(
                                color: const Color(0xff5B6477),
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {

                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) => const Center(
                                    child: CircularProgressIndicator(
                                      color: Color(0xFF33AF75),
                                    ),
                                  ),
                                );

                                bool success = await newReportRxObj.addReport(
                                    lat: controller.lat.value.toString(),
                                    long: controller.long.value.toString(),
                                    title: controller.locationName.value.toString(),
                                    details: controller.whatWasStolen.value.toString(),
                                    value: controller.estimatedValue.value.toString(),
                                    date: controller.stolenDate.value.toString(),
                                    time: controller.stolenTime.value.toString(),
                                    additionalInfo: controller.additionalInfo.value.toString(),
                                    policeReport: controller.policeReport.value.toString() == "Yes"? 'yes' : 'no',
                                    crimeRef: controller.crimeRef.value.toString(),
                                    images: controller.images,
                                ) ;

                                Navigator.of(context).pop();

                                if(success) {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return CustomDialogBox();
                                    },
                                  );
                                }
                              },
                              child: Image.asset(
                                AppImages.submit_button,
                                height: 40.h,
                                width: 200.w,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30.h),
                      ],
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