import 'package:aj_business26/common_widgets/j_text_field.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/title_bar.dart';
import '../../../helpers/toast.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

 final TextEditingController _currentPassController = TextEditingController();
 final TextEditingController _newPassController = TextEditingController();
 final TextEditingController _confirmPassController = TextEditingController();

 final _formKey = GlobalKey<FormState>();

 bool isLoading = false;

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: Stack(
        children: [
          Image.asset(
            AppImages.appBackground,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 20.h),

                  CustomAppBackTitleBar(
                    title: "Change Password",
                    isBack: true,
                  ),

                  SizedBox(height: 32.h),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 32.h),

                          /// Current Password
                          Text(
                            "Current Password",
                            style:
                            TextFontStyle.textStyle14w500c242424.copyWith(
                              color: const Color(0xff27322F),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          JCustomTextField(
                            controller: _currentPassController,
                            hintText: 'Enter your current password',
                            fieldColor: Colors.white,
                            height: 52.h,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your current password';
                              }
                              return null;
                            }
                          ),

                          SizedBox(height: 16.h),

                          /// New Password
                          Text(
                            "New Password",
                            style:
                            TextFontStyle.textStyle14w500c242424.copyWith(
                              color: const Color(0xff27322F),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          JCustomTextField(
                            controller: _newPassController,
                            hintText: 'Enter new password',
                            fieldColor: Colors.white,
                            height: 52.h,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your new password';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters long';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 16.h),

                          /// Confirm Password
                          Text(
                            "Confirm Password",
                            style:
                            TextFontStyle.textStyle14w500c242424.copyWith(
                              color: const Color(0xff27322F),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          JCustomTextField(
                            controller: _confirmPassController,
                            hintText: 'Enter confirm password',
                            fieldColor: Colors.white,
                            height: 52.h,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your confirm password';
                              }
                              if (value != _newPassController.text) {
                                return 'Passwords do not match';
                              }
                              return null;
                            },
                          ),

                          /// Extra space so scroll doesn’t hide under button
                          SizedBox(height: 120.h),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      /// ✅ Bottom Buttons Fixed
      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerFloat,

      floatingActionButton: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              /// Cancel Button
              Expanded(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: const Color(0xff5F6C7B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              SizedBox(width: 12.w),

              /// Change Password Image Button
              Expanded(
                flex: 2,
                child: isLoading == true? SizedBox(width: 40, height: 40 ,child: Center(child: CircularProgressIndicator())) : GestureDetector(
                  onTap: () async {

                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        isLoading = true;
                      });

                      final success = await changePassRxObj.changePass(currentPass: _currentPassController.text, newPass: _newPassController.text, confirmPass: _confirmPassController.text);
                      setState(() {
                        isLoading = false;
                      });

                      if (success) {
                        Navigator.pop(context);
                        ToastUtil.showLongToast("Password Changed");
                      }

                    } else {
                      return;
                    }


                  },
                  child: Image.asset(
                    AppImages.changePassButton,
                    height: 52.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}