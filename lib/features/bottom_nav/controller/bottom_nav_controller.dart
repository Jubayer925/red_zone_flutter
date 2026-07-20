import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../alerts/screen/alert_screen.dart';
import '../../map/screen/map_screen.dart';
import '../../my_reports/view/my_reports_screen.dart';
import '../../profile/screen/profile_screen.dart';

class BottomNavController extends GetxController {
  var selectedIndex = 0.obs;

  final List<Widget> pages = [
    MapScreen(),
    MyReportScreen(),
    AlertScreen(),
    ProfileScreen(),
  ];

  void onTabTap(int index) {
    selectedIndex.value = index;
  }
}