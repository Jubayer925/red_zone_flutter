import 'package:aj_business26/assets_helper/app_icons.dart';
import 'package:aj_business26/features/map/model/nearby_reports_model.dart';
import 'package:aj_business26/helpers/di.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/title_bar.dart';
import '../../../constants/app_constants.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../my_reports/widget/report_list_shimmer.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {

  var selected = 'All';


  @override
  void initState() {
    // TODO: implement initState
    getNearbyReportRxObj.getNearbyList(appData.read(kKeySelectedLat).toString(), appData.read(kKeySelectedLng).toString());
    super.initState();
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

          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                SizedBox(height: 50.h,),
                CustomAppBackTitleBar(
                  title: "Alerts",
                  isBack: false,
                ),
                SizedBox(height: 22.h,),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [

                      /// ================= ALL BUTTON =================
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selected = 'All';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                          decoration: ShapeDecoration(
                            color: selected == 'All'
                                ? const Color(0xFF33AF75)
                                : Colors.transparent,
                            shape: RoundedRectangleBorder(
                              side: selected == 'All'
                                  ? BorderSide.none
                                  : const BorderSide(
                                width: 1,
                                color: Color(0xFF6B7280),
                              ),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "All",
                              style:
                              TextFontStyle.textStyle14w500c242424.copyWith(
                                color: selected == 'All'
                                    ? Colors.white
                                    : const Color(0xff6B7280),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 12.w,),

                      /// ================= UNREAD BUTTON =================
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selected = 'Unread';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                          decoration: ShapeDecoration(
                            color: selected == 'Unread'
                                ? const Color(0xFF33AF75)
                                : Colors.transparent,
                            shape: RoundedRectangleBorder(
                              side: selected == 'Unread'
                                  ? BorderSide.none
                                  : const BorderSide(
                                width: 1,
                                color: Color(0xFF6B7280),
                              ),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Unread",
                              style:
                              TextFontStyle.textStyle14w500c242424.copyWith(
                                color: selected == 'Unread'
                                    ? Colors.white
                                    : const Color(0xff6B7280),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                SizedBox(height: 24.h,),

                Expanded(
                  child: StreamBuilder<NearbyReportsModel>(
                      stream: getNearbyReportRxObj.dataFetcher.stream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const ReportListShimmer();
                        }

                        if (!snapshot.hasData) {
                          return const SizedBox();
                        }

                        final data = snapshot.data?.data;

                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: data?.length??0,
                          itemBuilder: (context, index) {

                            final value = data?[index];
                            return Padding(
                              padding: EdgeInsets.only(left: 20, right: 20, bottom: 16),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.only(left: 6),
                                clipBehavior: Clip.antiAlias,
                                decoration: ShapeDecoration(
                                  color: Color(0xffFF4242),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Container(
                                  width: double.infinity,
                                  padding:  EdgeInsets.only(left: 6),
                                  clipBehavior: Clip.antiAlias,
                                  decoration: ShapeDecoration(
                                    color: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Padding(padding: EdgeInsets.only(
                                      top: 16,
                                      left: 8,
                                      right: 16,
                                      bottom: 16
                                  ) , child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset(AppIcons.redAlert, height: 44.h, width: 44.w,),
                                          SizedBox(width: 8.w,),
                                          Expanded(child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      "Theft Reported Nearby",
                                                      style:
                                                      TextFontStyle.textStyle14w500c242424.copyWith(
                                                        color:  Color(0xff071431),
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 6.w,),
                                                  Text(
                                                    value?.time?.toString()??"",
                                                    style:
                                                    TextFontStyle.textStyle14w500c242424.copyWith(
                                                      color:  Color(0xff798090),
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 2.h,),
                                              Text(
                                                "${value?.locationTitle.toString()} ${value?.distance?.toString()} from your location",
                                                style:
                                                TextFontStyle.textStyle14w500c242424.copyWith(
                                                  color:  Color(0xff798090),
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),

                                            ],
                                          ))
                                        ],
                                      ),
                                      SizedBox(height: 20.h,),
                                      Stack(
                                        children: [
                                          SizedBox(
                                            height: 150.h,
                                            width: double.infinity,
                                            child: GoogleMap(
                                              initialCameraPosition: CameraPosition(
                                                target: LatLng(
                                                  double.tryParse(value?.latitude.toString() ?? "0.0") ?? 0.0,
                                                  double.tryParse(value?.longitude.toString() ?? "0.0") ?? 0.0, // ✅ FIXED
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
                                                    double.tryParse(value?.latitude.toString() ?? "0.0") ?? 0.0,
                                                    double.tryParse(value?.longitude.toString() ?? "0.0") ?? 0.0, // ✅ FIXED
                                                  ),
                                                ),
                                              },
                                              zoomGesturesEnabled: true,
                                              scrollGesturesEnabled: true,
                                              tiltGesturesEnabled: true,
                                              rotateGesturesEnabled: true,
                                              zoomControlsEnabled: false,
                                              myLocationButtonEnabled: false,
                                            ),
                                          ),
                                          Positioned(
                                            right: 12,
                                            bottom: 12,
                                            child: Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    getMyReportDetailsRxObj.getReportDetails(value?.id?.toString()??"");
                                                    NavigationService.navigateTo(Routes.reportDetailsScreen);
                                                  },
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                    decoration: ShapeDecoration(
                                                      color: Colors.white /* Neutral-N0 */,
                                                      shape: RoundedRectangleBorder(
                                                        side: BorderSide(
                                                          width: 1,
                                                          color: const Color(0xFF33AF75) /* Brand-Color-Primary-Color */,
                                                        ),
                                                        borderRadius: BorderRadius.circular(8),
                                                      ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        "View Details",
                                                        style:
                                                        TextFontStyle.textStyle14w500c242424.copyWith(
                                                          color:  Color(0xff33AF75),
                                                          fontSize: 12.sp,
                                                          fontWeight: FontWeight.w400,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 8.w,),

                                                GestureDetector(
                                                  onTap: () {},
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                    decoration: ShapeDecoration(
                                                      color: const Color(0xFF33AF75) /* Brand-Color-Primary-Color */,
                                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        SvgPicture.asset(AppIcons.viewOnMapIcon, height: 16.h, width: 16.w,),
                                                        SizedBox(width: 4.w,),
                                                        Text(
                                                          "View On Map",
                                                          style:
                                                          TextFontStyle.textStyle14w500c242424.copyWith(
                                                            color:  Colors.white,
                                                            fontSize: 12.sp,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),),
                                ),
                              ),
                            );
                          },
                        );
                    } )

                )
              ],
            ),
          )
        ],
      ),
    );
  }
}