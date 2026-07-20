import 'dart:io';

import 'package:aj_business26/assets_helper/app_icons.dart';
import 'package:aj_business26/common_widgets/custom_network_image.dart';
import 'package:aj_business26/common_widgets/j_text_field.dart';
import 'package:aj_business26/helpers/toast.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/title_bar.dart';

class EditInformationScreen extends StatefulWidget {
  final String name;
  final String image;
  final String email;
  final String phone;
  const EditInformationScreen({super.key, required this.name, required this.email, required this.phone, required this.image});

  @override
  State<EditInformationScreen> createState() => _EditInformationScreenState();
}





class _EditInformationScreenState extends State<EditInformationScreen> {

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  bool isLoading = false;

  final ImagePicker _picker = ImagePicker();

  XFile? selectedImage;
  Future<void> pickImage(ImageSource source, {required bool isFront}) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        selectedImage = pickedFile;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    _nameController.text = widget.name;
    _emailController.text = widget.email;
    _phoneController.text = widget.phone;
    super.initState();
  }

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
            child: Column(
              children: [
                SizedBox(height: 20.h),

                CustomAppBackTitleBar(
                  title: "Edit Information",
                  isBack: true,
                ),

                SizedBox(height: 32.h),

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Stack(
                              children: [

                                ClipOval(child: selectedImage != null
                                    ? Image.file(
                                  File(selectedImage!.path),
                                  fit: BoxFit.cover,
                                  width: 100.w,
                                  height: 100.h,
                                ) : CustomNetworkImage(imageUrl: widget.image.toString(), height: 100.h, width: 100.w,)),
                                Positioned(
                                  bottom: 5,
                                  right: -3,
                                  child: GestureDetector(
                                    onTap: () {
                                      _showPicker(context);
                                    },
                                      child: SvgPicture.asset(AppIcons.imagePick, height: 24.h, width: 24.w,)),
                                )
                              ],
                              clipBehavior: Clip.none,
                            ),
                            SizedBox(height: 12.h,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(widget.name.toString(), style: TextFontStyle.textStyle14w500c242424.copyWith(
                                    color: Color(0xff071431),
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w500
                                ),),
                              ],
                            ),
                          ],
                        ),

                        SizedBox(height: 40.h),
                        /// Current Password
                        Text(
                          "Full Name",
                          style:
                          TextFontStyle.textStyle14w500c242424.copyWith(
                            color: const Color(0xff27322F),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        JCustomTextField(
                          controller: _nameController,
                          hintText: 'Enter your full name',
                          fieldColor: Colors.white,
                          height: 52.h,
                        ),

                        SizedBox(height: 16.h),

                        /// New Password
                        Text(
                          "Email",
                          style:
                          TextFontStyle.textStyle14w500c242424.copyWith(
                            color: const Color(0xff27322F),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        JCustomTextField(
                          read: true,
                          controller: _emailController,
                          hintText: 'Enter your email address',
                          fieldColor: Colors.white,
                          height: 52.h,
                        ),

                        SizedBox(height: 16.h),

                        /// Confirm Password
                        Text(
                          "Phone",
                          style:
                          TextFontStyle.textStyle14w500c242424.copyWith(
                            color: const Color(0xff27322F),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        JCustomTextField(
                          controller: _phoneController,
                          hintText: 'Enter your phone number',
                          fieldColor: Colors.white,
                          height: 52.h,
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
                    setState(() {
                      isLoading = true;
                    });

                    final success = await editProfileRxObj.editProfile(
                        email: _emailController.text,
                        name: _nameController.text,
                        phone: _phoneController.text,
                        profile_picture: selectedImage
                    );
                    setState(() {
                      isLoading = false;
                    });

                    if (success) {
                      Navigator.pop(context);
                      ToastUtil.showLongToast("Profile Updated");
                      getMyProfileRxObj.getMyProfile();
                    }
                  },
                  child: Image.asset(
                    AppImages.saveButton,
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

  void _showPicker(BuildContext context,) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  pickImage(ImageSource.gallery, isFront: true);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  pickImage(ImageSource.camera, isFront: true);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

}