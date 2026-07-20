import 'package:aj_business26/assets_helper/app_colors.dart';
import 'package:aj_business26/assets_helper/app_image.dart';
import 'package:aj_business26/common_widgets/custom_network_image.dart';
import 'package:aj_business26/features/profile/model/profile_model.dart';
import 'package:aj_business26/features/profile/widget/profile_shimmer.dart';
import 'package:aj_business26/helpers/ui_helpers.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../common_widgets/title_bar.dart';
import '../widget/profile_items_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  @override
  void initState() {
    // TODO: implement initState
    getMyProfileRxObj.getMyProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Image.asset(AppImages.appBackground, height: double.infinity, width: double.infinity, fit: BoxFit.cover,),
              Positioned(
                top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Column(
                children: [
                  SizedBox(height: 50.h,),
                  CustomAppBackTitleBar(
                    title: "Profile",
                    isBack: false,
                  ),

                  StreamBuilder<ProfileModel>(
                    stream: getMyProfileRxObj.dataFetcher.stream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const ProfileShimmer();
                      }

                      if (!snapshot.hasData) {
                        return const SizedBox();
                      }

                      final data = snapshot.data?.data;

                      return Expanded(child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            UIHelper.verticalSpace(32.h),
                            ClipOval(child: CustomNetworkImage(imageUrl: data?.image?.toString()??"", height: 100.h, width: 100.w,)),
                            SizedBox(height: 12.h,),
                            Text(data?.name?.toString()??"", style: TextFontStyle.textStyle14w500c242424.copyWith(
                                color: Color(0xff071431),
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500
                            ),),
                            Text(data?.email?.toString()??"", style: TextFontStyle.textStyle14w500c242424.copyWith(
                                color: Color(0xff6A7283),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400
                            ),),
                            SizedBox(height: 40.h,),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 20),
                              width: double.infinity,
                              decoration: ShapeDecoration(
                                color: Colors.white ,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                shadows: [
                                  BoxShadow(
                                    color: Color(0x19000000),
                                    blurRadius: 20,
                                    offset: Offset(0, 0),
                                    spreadRadius: 0,
                                  )
                                ],
                              ),
                              child: Padding(padding: EdgeInsets.all(16), child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Your Total Reports", style: TextFontStyle.textStyle14w500c242424.copyWith(
                                      color: AppColors.primaryColor,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500
                                  ),),

                                  Text(data?.reportCount?.toString()??"", style: TextFontStyle.textStyle14w500c242424.copyWith(
                                      color: AppColors.primaryColor,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500
                                  ),),
                                ],
                              ),),
                            ),
                            SizedBox(height: 16.h,),
                            ProfileItemsWidget(
                              name: data?.name?.toString()??"",
                              email: data?.email?.toString()??"",
                              phone: data?.phone?.toString()??"",
                              image: data?.image?.toString()??"",
                              isSwitchOn: data?.alert??true,
                            ),
                            SizedBox(height: 30.h,)
                          ],
                        ),
                      ));
                      },
                  ),

                ],
              ))
            ],
          ),
        )
      ],
    );
  }
}

