import 'dart:async';
import 'dart:math';
import 'package:aj_business26/assets_helper/app_icons.dart';
import 'package:aj_business26/assets_helper/app_image.dart';
import 'package:aj_business26/common_widgets/custom_network_image.dart';
import 'package:aj_business26/constants/app_constants.dart';
import 'package:aj_business26/features/map/model/nearby_reports_model.dart';
import 'package:aj_business26/features/map/widget/home_bottom_sheet.dart';
import 'package:aj_business26/features/profile/model/profile_model.dart';
import 'package:aj_business26/helpers/all_routes.dart';
import 'package:aj_business26/helpers/di.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:aj_business26/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart' as geo;
import '../../../assets_helper/app_fonts.dart';
import '../../../common_widgets/custom_button/custom_text_field.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  double _currentZoom = 14.0;
  
  Set<Marker> _markers = {};
  Set<Circle> _circles = {};
  List<Datum> _reports = [];
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  BitmapDescriptor? redZoneIcon;
  BitmapDescriptor? orangeZoneIcon;

  @override
  void initState() {
    super.initState();
    _loadCustomIcons();
    getNearbyReportRxObj.getNearbyList(
      appData.read(kKeySelectedLat).toString(), 
      appData.read(kKeySelectedLng).toString()
    );
    
    // Fetch profile for the top avatar
    getMyProfileRxObj.getMyProfile();

    getNearbyReportRxObj.dataFetcher.stream.listen((event) {
      if (event.data != null) {
        if (mounted) {
          setState(() {
            _reports = event.data!;
            _updateMapElements();
          });
        }
      }
    });
  }

  Future<void> _loadCustomIcons() async {
    redZoneIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(30, 30)),
      AppImages.redZoneCenterIcon,
    );
    orangeZoneIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(30, 30)),
      AppImages.orrangeZoneCenterIcon,
    );
    _updateMapElements();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () async {
      if (query.isNotEmpty) {
        try {
          List<geo.Location> locations = await geo.locationFromAddress(query);
          if (locations.isNotEmpty) {
            final loc = locations.first;
            _mapController?.animateCamera(
              CameraUpdate.newLatLng(LatLng(loc.latitude, loc.longitude)),
            );
          }
        } catch (e) {
          debugPrint("Error searching location: $e");
        }
      }
    });
  }

  // Helper to calculate distance between two coordinates in meters
  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 - c((lat2 - lat1) * p) / 2 + 
          c(lat1 * p) * c(lat2 * p) * 
          (1 - c((lon2 - lon1) * p)) / 2;
    return 12742 * asin(sqrt(a)) * 1000; // Distance in meters
  }

  void _updateMapElements() {
    if (_reports.isEmpty) {
      if (mounted) {
        setState(() {
          _markers.clear();
          _circles.clear();
        });
      }
      return;
    }

    final bool isZoomedIn = _currentZoom >= 16.0;
    
    Set<Marker> newMarkers = {};
    Set<Circle> newCircles = {};

    // Add a simple radius to represent the user's location
    final double userLat = appData.read(kKeySelectedLat) ?? 0.0;
    final double userLng = appData.read(kKeySelectedLng) ?? 0.0;
    if (userLat != 0.0) {
      newCircles.add(
        Circle(
          circleId: const CircleId("user_location_radius"),
          center: LatLng(userLat, userLng),
          radius: 150, // 150 meters radius
          fillColor: Colors.blue.withOpacity(0.1),
          strokeColor: Colors.blue.withOpacity(0.2),
          strokeWidth: 1,
        ),
      );
    }

    if (isZoomedIn) {
      for (var report in _reports) {
        final double lat = double.tryParse(report.latitude ?? "0") ?? 0;
        final double lng = double.tryParse(report.longitude ?? "0") ?? 0;
        
        if (lat != 0 && lng != 0) {
          newMarkers.add(
            Marker(
              markerId: MarkerId("report_${report.id}"),
              position: LatLng(lat, lng),
              onTap: () {
                debugPrint("Individual Report tapped: Name: ${report.locationTitle}, ID: ${report.id}");
                HomeBottomSheet.show(
                    context,
                    report.image.toString()??"",
                    report.locationTitle ?? "Theft Reported",
                    report.date ?? "",
                    report.time ?? "",
                     report.reportDetails?.toString()??'',
                  report.id?.toString()??""
                );
              },
              icon: redZoneIcon ?? BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
              infoWindow: InfoWindow(
                title: report.locationTitle ?? "Theft Reported",
                snippet: "ID: ${report.id}, Date: ${report.date ?? ''}",
              ),
            ),
          );
        }
      }
    } else {
      // Zoning logic with 300m radius
      List<bool> handled = List.filled(_reports.length, false);

      for (int i = 0; i < _reports.length; i++) {
        if (handled[i]) continue;

        final double lat1 = double.tryParse(_reports[i].latitude ?? "0") ?? 0;
        final double lon1 = double.tryParse(_reports[i].longitude ?? "0") ?? 0;
        
        if (lat1 == 0 || lon1 == 0) continue;

        List<int> cluster = [i];
        handled[i] = true;

        for (int j = i + 1; j < _reports.length; j++) {
          if (handled[j]) continue;

          final double lat2 = double.tryParse(_reports[j].latitude ?? "0") ?? 0;
          final double lon2 = double.tryParse(_reports[j].longitude ?? "0") ?? 0;

          if (_calculateDistance(lat1, lon1, lat2, lon2) <= 300) {
            cluster.add(j);
            handled[j] = true;
          }
        }

        final int count = cluster.length;
        Color zoneColor;
        String riskLevel;
        BitmapDescriptor? zoneIcon;

        if (count >= 4) {
          zoneColor = Colors.red;
          riskLevel = "High Risk";
          zoneIcon = redZoneIcon;
        } else {
          zoneColor = Colors.orange;
          riskLevel = "Medium Risk";
          zoneIcon = orangeZoneIcon;
        }

        // Add zone center icon
        if (zoneIcon != null) {
          newMarkers.add(
            Marker(
              markerId: MarkerId("zone_marker_$i"),
              position: LatLng(lat1, lon1),
              icon: zoneIcon,
              anchor: const Offset(0.5, 0.5), // Center the icon
              onTap: () {
                 debugPrint("Zone tapped: $riskLevel, Count: $count");
                 for (var index in cluster) {
                   debugPrint("Report ID in zone: ${_reports[index].id}");
                 }
              },
            ),
          );
        }

        newCircles.add(
          Circle(
            circleId: CircleId("zone_circle_$i"),
            center: LatLng(lat1, lon1),
            radius: 300,
            fillColor: zoneColor.withOpacity(0.3),
            strokeColor: zoneColor.withOpacity(0.5),
            strokeWidth: 1,
            consumeTapEvents: true,
            onTap: () {
               debugPrint("Zone tapped: $riskLevel, Count: $count");
               for (var index in cluster) {
                 debugPrint("Report ID in zone: ${_reports[index].id}");
               }
            },
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        _markers = newMarkers;
        _circles = newCircles;
      });
    }
  }

  void _handleCameraMove(CameraPosition position) {
    double oldZoom = _currentZoom;
    _currentZoom = position.zoom;

    bool wasZoomedIn = oldZoom >= 16.0;
    bool isZoomedIn = _currentZoom >= 16.0;

    if (wasZoomedIn != isZoomedIn) {
      _updateMapElements();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double lat = appData.read(kKeySelectedLat) ?? 0.0;
    final double lng = appData.read(kKeySelectedLng) ?? 0.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(AppImages.homeIcon, height: 38.h, width: 38.w),
                      SizedBox(width: 9.w),
                      Text(
                        "Toolsth",
                        style: TextFontStyle.textStyle14w500c242424.copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: ShapeDecoration(
                          color: const Color(0xFFDAE8D7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(44.17),
                          ),
                        ),
                        child: Row(
                          children: [
                            // GestureDetector(
                            //     onTap: () {
                            //       // Navigate to Alert (part of bottom nav screen, index 2)
                            //       NavigationService.navigateTo(Routes.bottomNav);
                            //       // In a real app, you'd use a controller to switch the tab
                            //     },
                            //     child: SvgPicture.asset(AppIcons.homeNoti, height: 34.h, width: 34.w)),
                            // SizedBox(width: 10.w),
                            StreamBuilder<ProfileModel>(
                              stream: getMyProfileRxObj.dataFetcher.stream,
                              builder: (context, snapshot) {
                                final profileImage = snapshot.data?.data?.image ?? "";
                                return Container(
                                  height: 34.h,
                                  width: 34.w,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(99.r),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(2),
                                    child: ClipOval(
                                      child: profileImage.isNotEmpty 
                                        ? CustomNetworkImage(imageUrl: profileImage, height: double.infinity, width: double.infinity,)
                                        : Image.asset(
                                            AppImages.demo_image,
                                            height: double.infinity,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                    ),
                                  ),
                                );
                              }
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  CustomTextField(
                    controller: _searchController,
                    hintText: "Search post code or area...",
                    prefixIcon: SvgPicture.asset(AppIcons.homeSearch, height: 24.h, width: 24.w),
                    onChanged: _onSearchChanged,
                  ),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
            Expanded(
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(lat, lng),
                  zoom: 14.0,
                ),
                onMapCreated: (controller) => _mapController = controller,
                onCameraMove: _handleCameraMove,
                markers: _markers,
                circles: _circles,
                myLocationEnabled: true,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
                myLocationButtonEnabled: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
