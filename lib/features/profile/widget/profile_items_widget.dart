import 'package:aj_business26/assets_helper/app_icons.dart';
import 'package:aj_business26/constants/app_constants.dart';
import 'package:aj_business26/features/profile/widget/custom_shaddow_container.dart';
import 'package:aj_business26/features/profile/widget/log_out.dart';
import 'package:aj_business26/helpers/all_routes.dart';
import 'package:aj_business26/helpers/di.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:aj_business26/helpers/toast.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../assets_helper/app_fonts.dart';
import 'delete_account.dart';

class ProfileItemsWidget extends StatefulWidget {
  final String name;
  final String email;
  final String phone;
  final String image;
  final bool isSwitchOn;
  const ProfileItemsWidget({
    super.key, required this.name, required this.email, required this.phone, required this.image, required this.isSwitchOn,
  });

  @override
  State<ProfileItemsWidget> createState() => _ProfileItemsWidgetState();
}

class _ProfileItemsWidgetState extends State<ProfileItemsWidget> {

  bool isSwitched = true;

  @override
  void initState() {
    // TODO: implement initState
    isSwitched = widget.isSwitchOn;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomShaddowContainer(
        padding: 20.0,
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                NavigationService.navigateToWithArgs(Routes.editInformationScreen,
                    {
                      'name': widget.name,
                      'email': widget.email,
                      'phone': widget.phone,
                      'image': widget.image,
                    });
              },
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.profilCircle, height: 24.h, width: 24.w,),
                  SizedBox(width: 12.w,),
                  Text("Edit Information", style: TextFontStyle.textStyle14w500c242424.copyWith(
                      color: Color(0xff343E56),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400
                  ),),
                  Spacer(),
                  SvgPicture.asset(AppIcons.rightArrow, height: 24.h, width: 24.w,),
                ],
              ),
            ),
            SizedBox(height: 20.h,),
            Container(color: Color(0xffDFE0E4), width: double.infinity, height: 1.h,),
            SizedBox(height: 20.h,),

            GestureDetector(
              onTap: () {
                NavigationService.navigateTo(Routes.changePasswordScreen);
              },
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.lock, height: 24.h, width: 24.w,),
                  SizedBox(width: 12.w,),
                  Text("Change Password", style: TextFontStyle.textStyle14w500c242424.copyWith(
                      color: Color(0xff343E56),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400
                  ),),
                  Spacer(),
                  SvgPicture.asset(AppIcons.rightArrow, height: 24.h, width: 24.w,),
                ],
              ),
            ),
            SizedBox(height: 20.h,),
            Container(color: Color(0xffDFE0E4), width: double.infinity, height: 1.h,),
            SizedBox(height: 20.h,),

            Row(
              children: [
                SvgPicture.asset(AppIcons.lock, height: 24.h, width: 24.w,),
                SizedBox(width: 12.w,),
                Text("Alerts", style: TextFontStyle.textStyle14w500c242424.copyWith(
                    color: Color(0xff343E56),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400
                ),),
                Spacer(),
                GestureDetector(
                    onTap: () async {
                      final previous = isSwitched;

                      setState(() {
                        isSwitched = !isSwitched;
                      });

                      final success = await toggleAlertsRxObj.toggleNow();

                      if (!success) {
                        // rollback if API fails
                        setState(() {
                          isSwitched = previous;
                        });
                      } else {
                        ToastUtil.showShortToast("Success");
                        getMyProfileRxObj.getMyProfile();
                      }
                    },
                    child: SvgPicture.asset(isSwitched ? AppIcons.toggleFill : AppIcons.toggle, height: 31.h, width: 53.w,)),
              ],
            ),
            SizedBox(height: 20.h,),
            Container(color: Color(0xffDFE0E4), width: double.infinity, height: 1.h,),
            SizedBox(height: 20.h,),

            Row(
              children: [
                SvgPicture.asset(AppIcons.support, height: 24.h, width: 24.w,),
                SizedBox(width: 12.w,),
                Text("Contact Support", style: TextFontStyle.textStyle14w500c242424.copyWith(
                    color: Color(0xff343E56),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400
                ),),
                Spacer(),
                SvgPicture.asset(AppIcons.rightArrow, height: 24.h, width: 24.w,),
              ],
            ),
            SizedBox(height: 20.h,),
            Container(color: Color(0xffDFE0E4), width: double.infinity, height: 1.h,),
            SizedBox(height: 20.h,),

            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return DeleteDialog(
                      onCancel: () => Navigator.pop(context),
                      onConfirm: () async {
                      },
                    );
                  },
                );
              },
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.delete, height: 24.h, width: 24.w,),
                  SizedBox(width: 12.w,),
                  Text("Delete Account", style: TextFontStyle.textStyle14w500c242424.copyWith(
                      color: Color(0xff343E56),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400
                  ),),
                  Spacer(),
                  SvgPicture.asset(AppIcons.rightArrow, height: 24.h, width: 24.w,),
                ],
              ),
            ),
            SizedBox(height: 20.h,),
            Container(color: Color(0xffDFE0E4), width: double.infinity, height: 1.h,),
            SizedBox(height: 20.h,),

            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return LogoutDialog(
                      onCancel: () => Navigator.pop(context),
                      onConfirm: () async {
                        appData.write(kKeyIsLoggedIn, false);
                        NavigationService.navigateToReplacement(Routes.loginScreen);
                      },
                    );
                  },
                );
              },
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.logout, height: 24.h, width: 24.w,),
                  SizedBox(width: 12.w,),
                  Text("Log Out", style: TextFontStyle.textStyle14w500c242424.copyWith(
                      color: Color(0xffFF4842),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400
                  ),),
                  Spacer(),
                ],
              ),
            ),
          ],
        ));
  }
}