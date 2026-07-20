import 'package:aj_business26/assets_helper/app_icons.dart';
import 'package:aj_business26/helpers/all_routes.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../assets_helper/app_colors.dart';
import '../controller/bottom_nav_controller.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  Widget _buildTabItem({
    required int index,
    required String icon,
    required String selectedIcon,
    required String label,
    required BottomNavController controller,
  }) {
    return Expanded(
      child: Obx(() {
        final bool isSelected = controller.selectedIndex.value == index;

        return InkResponse(
          radius: 28,
          splashColor: AppColors.primaryColor.withValues(alpha: .25),
          highlightColor: Colors.transparent,
          onTap: () => controller.onTabTap(index),
          child: SizedBox(
            height: 60.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  isSelected ? selectedIcon : icon,
                  height: 22.h,
                  width: 22.h,
                  colorFilter: ColorFilter.mode(
                    isSelected
                        ? AppColors.primaryColor
                        : const Color(0xffA5ACA9),
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: isSelected
                        ? AppColors.primaryColor
                        : const Color(0xffA5ACA9),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final BottomNavController controller = Get.put(BottomNavController());

    return Obx(
          () => Scaffold(
        body: controller.pages[controller.selectedIndex.value],

        /// CENTER PLUS BUTTON
        floatingActionButton: InkResponse(
          radius: 35,
          splashColor: AppColors.primaryColor.withValues(alpha: .3),
          onTap: () {
            NavigationService.navigateTo(Routes.newReport1Screen);
          },
          child: SvgPicture.asset(
            AppIcons.plusIcon,
            height: 65.h,
            width: 65.h,
          ),
        ),

        floatingActionButtonLocation:
        FloatingActionButtonLocation.centerDocked,

        /// BOTTOM NAV BAR
        bottomNavigationBar: BottomAppBar(
          notchMargin: 6,
          color: AppColors.whiteColor,
          elevation: 10,
          child: SizedBox(
            height: 75.h,
            child: Row(
              children: [

                /// MAP
                _buildTabItem(
                  index: 0,
                  icon: AppIcons.map,
                  selectedIcon: AppIcons.mapFill,
                  label: "Map",
                  controller: controller,
                ),

                /// MY REPORT
                _buildTabItem(
                  index: 1,
                  icon: AppIcons.report,
                  selectedIcon: AppIcons.reportFill,
                  label: "My Reports",
                  controller: controller,
                ),

                /// SPACE FOR FAB
                SizedBox(width: 60.w),

                /// ALERTS
                _buildTabItem(
                  index: 2,
                  icon: AppIcons.alert,
                  selectedIcon: AppIcons.alertFill,
                  label: "Alerts",
                  controller: controller,
                ),

                /// PROFILE
                _buildTabItem(
                  index: 3,
                  icon: AppIcons.user,
                  selectedIcon: AppIcons.userFill,
                  label: "Profile",
                  controller: controller,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}