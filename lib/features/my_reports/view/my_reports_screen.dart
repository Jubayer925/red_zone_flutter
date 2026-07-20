import 'package:aj_business26/common_widgets/custom_network_image.dart';
import 'package:aj_business26/features/my_reports/model/my_report_list_model.dart';
import 'package:aj_business26/features/my_reports/widget/report_list_shimmer.dart';
import 'package:aj_business26/helpers/all_routes.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/title_bar.dart';
import '../widget/selection_row.dart';

class MyReportScreen extends StatefulWidget {
  const MyReportScreen({super.key});

  @override
  State<MyReportScreen> createState() => _MyReportScreenState();
}

class _MyReportScreenState extends State<MyReportScreen> {

  String selected = "All";

  @override
  void initState() {
    // TODO: implement initState
    getMyReportListRxRxObj.getReportList('');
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
                SizedBox(height: 50.h),

                CustomAppBackTitleBar(
                  title: "My Report",
                  isBack: false,
                ),

                SizedBox(height: 22.h),

                /// 🔹 Filter Widget Call
                ReportFilterWidget(
                  selected: selected,
                  onChanged: (value) {
                    setState(()  {
                      selected = value;
                      if(value == "All") {
                        getMyReportListRxRxObj.getReportList('');
                      } else if(value == "Verified") {
                        getMyReportListRxRxObj.getReportList('verified');
                      } else if(value == "Pending") {
                        getMyReportListRxRxObj.getReportList('pending');
                      }
                    });
                  },
                ),

                SizedBox(height: 24.h),

                StreamBuilder<MyReportListModel>(
                  stream: getMyReportListRxRxObj.dataFetcher.stream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const ReportListShimmer();
                    }

                    if (!snapshot.hasData) {
                      return const SizedBox();
                    }

                    final data = snapshot.data?.data;

                    return  Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: data?.length??0,
                        itemBuilder: (context, index) {
                          final value = data?[index];

                          return Padding(
                            padding: const EdgeInsets.only(
                                left: 20, right: 20, bottom: 16),
                            child: GestureDetector(
                              onTap: () {
                                getMyReportDetailsRxObj.getReportDetails(value?.id?.toString()??"");
                                NavigationService.navigateTo(Routes.reportDetailsScreen);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(padding: EdgeInsets.all(12), child: Row(

                                  children: [
                                    ClipRRect(
                                        borderRadius: BorderRadius.circular(8),

                                        child: CustomNetworkImage(imageUrl: value?.image.toString()??"", height: 90.h, width: 90.w, fit: BoxFit.cover,)),
                                    SizedBox(width: 20.h,),
                                    Expanded(child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          value?.locationTitle?.toString()??"",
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
                                              value?.date?.toString()??"",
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
                                              value?.time?.toString()??"",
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
                                ),),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),

              ],
            ),
          )
        ],
      ),
    );
  }
}