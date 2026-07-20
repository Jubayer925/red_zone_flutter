import 'package:aj_business26/common_widgets/custom_network_image.dart';
import 'package:aj_business26/features/my_reports/model/report_details_model.dart' hide Image;
import 'package:aj_business26/features/my_reports/widget/report_details_skeleton.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/title_bar.dart';
import '../../../networks/api_acess.dart';
import 'package:flutter/material.dart';

class ReportDetailsScreen extends StatefulWidget {
  const ReportDetailsScreen({super.key});

  @override
  State<ReportDetailsScreen> createState() => _ReportDetailsScreenState();
}

class _ReportDetailsScreenState extends State<ReportDetailsScreen> {
  String mainImage = "";
  int selectedIndex = 0;
  int? _currentReportId;

  Widget infoItem(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: child,
    );
  }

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
                  title: "Report Details",
                  isBack: true,
                ),
                Expanded(
                  child: StreamBuilder<ReportDetailsModel>(
                    stream: getMyReportDetailsRxObj.dataFetcher.stream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const ReportDetailsSkeleton();
                      }

                      if (!snapshot.hasData || snapshot.data?.data == null) {
                        return const Center(child: Text("No details available"));
                      }

                      final data = snapshot.data!.data!;
                      final images = data.images ?? [];

                      // Sync mainImage with the current report data
                      if (_currentReportId != data.reportId) {
                        _currentReportId = data.reportId;
                        if (images.isNotEmpty) {
                          mainImage = images.first.url ?? "";
                          selectedIndex = 0;
                        } else {
                          mainImage = "";
                          selectedIndex = 0;
                        }
                      }

                      return SingleChildScrollView(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          children: [
                            SizedBox(height: 20.h),

                            /// Main Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12.r),
                              child: CustomNetworkImage(
                                imageUrl: mainImage,
                                height: 200.h,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            SizedBox(height: 10.h),

                            /// Slider Indicator
                            if (images.length > 1)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  images.length,
                                  (index) => Container(
                                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                                    height: 6.h,
                                    width: 6.w,
                                    decoration: BoxDecoration(
                                      color: selectedIndex == index
                                          ? Colors.orange
                                          : Colors.grey[300],
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),

                            SizedBox(height: 12.h),

                            /// Thumbnail Images
                            if (images.isNotEmpty)
                              SizedBox(
                                height: 50.h,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: images.length,
                                  itemBuilder: (context, index) {
                                    final image = images[index];
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          mainImage = image.url ?? "";
                                          selectedIndex = index;
                                        });
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(right: 8.w),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: selectedIndex == index
                                                ? Colors.orange
                                                : Colors.transparent,
                                            width: 2,
                                          ),
                                          borderRadius: BorderRadius.circular(6.r),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(6.r),
                                          child: CustomNetworkImage(
                                            imageUrl: image.url ?? "",
                                            height: 45.h,
                                            width: 45.w,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                            SizedBox(height: 10.h),

                            /// Date Row
                            Row(
                              children: [
                                Icon(Icons.calendar_today,
                                    size: 16.sp, color: Colors.grey),
                                SizedBox(width: 6.w),
                                Text(
                                  data.date ?? "",
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                                SizedBox(width: 16.w),
                                Icon(Icons.access_time,
                                    size: 16.sp, color: Colors.grey),
                                SizedBox(width: 6.w),
                                Text(
                                  data.time ?? "",
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                              ],
                            ),

                            SizedBox(height: 14.h),

                            /// LOCATION
                            sectionCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.location_on,
                                              color: Colors.green),
                                          SizedBox(width: 6.w),
                                          Text(
                                            "Location",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w, vertical: 4.h),
                                        decoration: BoxDecoration(
                                          color: Colors.green,
                                          borderRadius:
                                              BorderRadius.circular(20.r),
                                        ),
                                        child: Text(
                                          "View Map",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    data.location?.title ?? "No Address",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  SizedBox(height: 10.h),

                                  /// Map Preview
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    child: SizedBox(
                                      height: 150.h,
                                      width: double.infinity,
                                      child: GoogleMap(
                                        initialCameraPosition: CameraPosition(
                                          target: LatLng(
                                            double.tryParse(data.location?.latitude?.toString() ?? "0.0") ?? 0.0,
                                            double.tryParse(data.location?.longitude?.toString() ?? "0.0") ?? 0.0,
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
                                            position: LatLng(
                                              double.tryParse(data.location?.latitude?.toString() ?? "0.0") ?? 0.0,
                                              double.tryParse(data.location?.longitude?.toString() ?? "0.0") ?? 0.0,
                                            ),
                                          ),
                                        },
                                        zoomGesturesEnabled: true,
                                        scrollGesturesEnabled: true,
                                        tiltGesturesEnabled: true,
                                        rotateGesturesEnabled: true,
                                        zoomControlsEnabled: true,
                                        myLocationButtonEnabled: false,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),

                            /// DETAILS
                            sectionCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Details",
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  infoItem(
                                    "Items Stolen",
                                    data.details ?? "N/A",
                                  ),
                                  infoItem(
                                    "Estimated value",
                                    "\$${data.value ?? "0"}",
                                  ),
                                  infoItem(
                                    "Date & Time",
                                    "${data.date ?? ""} (${data.time ?? ""})",
                                  ),
                                  infoItem(
                                    "Additional Information",
                                    data.additionalInfo ?? "None",
                                  ),
                                ],
                              ),
                            ),

                            /// POLICE REPORT
                            sectionCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Police Report",
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  infoItem(
                                    "Crime Reference Number",
                                    data.crimeReferenceNumber ?? "Not provided",
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 30.h),
                          ],
                        ),
                      );
                    },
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
