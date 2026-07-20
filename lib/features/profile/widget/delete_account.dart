import 'package:aj_business26/helpers/all_routes.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:aj_business26/helpers/toast.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../assets_helper/app_colors.dart';
import '../../../assets_helper/app_fonts.dart';

class DeleteDialog extends StatefulWidget {
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const DeleteDialog({
    Key? key,
    required this.onConfirm,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends State<DeleteDialog> {
  var isLoading = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.cFFFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      contentPadding: const EdgeInsets.all(16),
      content: SizedBox(
        height: 205.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Delete Account?",
                  style: TextFontStyle.textStyle14w500c242424.copyWith(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff25221F),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "Are you sure want to Delete your account?",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textStyle14w500c242424.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff637381),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: isLoading ? null : widget.onCancel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE0E0E0),
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("Cancel"),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: isLoading
                      ? SizedBox(
                          height: 40.h,
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 3),
                          ),
                        )
                      : ElevatedButton(
                          onPressed: () async {
                            setState(() {
                              isLoading = true;
                            });

                            final success = await deleteAccountRxObj.deleteAccount();
                            
                            if (!mounted) return;

                            setState(() {
                              isLoading = false;
                            });

                            if (success) {
                              Navigator.pop(context);
                              NavigationService.navigateToReplacement(Routes.loginScreen);
                              ToastUtil.showShortToast("Account Deleted");
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text("Delete"),
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
