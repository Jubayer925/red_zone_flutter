import 'package:aj_business26/features/new_report/screen/new_report1_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

// Your existing imports
import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../assets_helper/app_icons.dart';
import '../../../common_widgets/custom_button/custom_text_field.dart';
import '../../../common_widgets/title_bar.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class NewReport2Screen extends StatefulWidget {
  const NewReport2Screen({super.key});

  @override
  State<NewReport2Screen> createState() => _NewReport1ScreenState();
}

class _NewReport1ScreenState extends State<NewReport2Screen> {
  GoogleMapController? _mapController;
  LatLng _currentLatLng = const LatLng(23.8103, 90.4125); // Default Dhaka
  String _addressName = "Locating...";
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  /// Initial Fetch of Current Location
  Future<void> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    Position position = await Geolocator.getCurrentPosition();
    _updateLocation(LatLng(position.latitude, position.longitude));
  }

  /// Logic to update LatLng and resolve the Name of the place
  Future<void> _updateLocation(LatLng target) async {
    setState(() {
      _currentLatLng = target;
    });

    _mapController?.animateCamera(CameraUpdate.newLatLng(target));

    try {
      // Reverse Geocoding: Converts LatLng to a list of possible names/addresses
      List<Placemark> placemarks = await placemarkFromCoordinates(
          target.latitude,
          target.longitude
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        // Constructing a name: This will try to get the 'name' (e.g. Biriyani House)
        // if available, otherwise street/subLocality.
        setState(() {
          _addressName = "${place.name ?? ''} ${place.subLocality ?? ''}, ${place.locality ?? ''}".trim();
          if (_addressName.startsWith(',')) _addressName = _addressName.substring(1).trim();
        });
      }
    } catch (e) {
      debugPrint("Geocoding Error: $e");
    }
  }

  /// Search by Text (Zipcode or Area)
  Future<void> _searchArea(String query) async {
    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        _updateLocation(LatLng(locations[0].latitude, locations[0].longitude));
      }
    } catch (e) {
      // Handle silently or show toast
    }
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
          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 10.h),
                CustomAppBackTitleBar(
                  title: "Report Theft",
                  isBack: true,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24.h),
                        Image.asset(
                          AppImages.progress2Screen,
                          height: 65.h,
                          width: double.infinity,
                        ),
                        SizedBox(height: 48.h),
                        Text(
                          "Where did this happen",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            color: const Color(0xff071431),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 12.h),

                        // LOCATION DETAILS CARD
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: ShapeDecoration(
                            color: const Color(0x1933AF75),
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 1, color: Color(0x3333AF75)),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(AppIcons.locationIcon, height: 48.h, width: 48.w),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("Current Location",
                                            style: TextFontStyle.textStyle14w500c242424.copyWith(
                                              color: const Color(0xff071431),
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                            )),
                                        SizedBox(height: 6.h),
                                        Text(
                                          _addressName, // THIS SHOWS THE SELECTED NAME
                                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                                            color: const Color(0xff798090),
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: 20.h),
                              GestureDetector(
                                onTap: _determinePosition,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                  decoration: ShapeDecoration(
                                    color: const Color(0xFF33AF75),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(AppIcons.viewOnMapIcon, height: 20.h, width: 20.w),
                                      SizedBox(width: 12.w),
                                      Text("Use Current Location",
                                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                                            color: Colors.white,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                          )),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),

                        SizedBox(height: 24.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(height: 1.h, width: 60.w, color: const Color(0xff868686)),
                            SizedBox(width: 10.w),
                            Text("Or",
                                style: TextFontStyle.textStyle14w500c242424.copyWith(
                                  color: const Color(0xff868686),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                )),
                            SizedBox(width: 10.w),
                            Container(height: 1.h, width: 60.w, color: const Color(0xff868686)),
                          ],
                        ),
                        SizedBox(height: 24.h),

                        // SEARCH INPUT
                        CustomTextField(
                          controller: _searchController,
                          hintText: "Search post code or area...",
                          onChanged: (val) {
                            if (val.length > 3) _searchArea(val);
                          },
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: SvgPicture.asset(AppIcons.homeSearch, height: 24.h, width: 24.w),
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // INTERACTIVE MAP
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: SizedBox(
                            height: 200.h,
                            width: double.infinity,
                            child: GoogleMap(
                              initialCameraPosition: CameraPosition(target: _currentLatLng, zoom: 15),
                              onMapCreated: (controller) => _mapController = controller,

                              // THIS IS THE KEY: Tapping anywhere gets the location name
                              onTap: (LatLng tappedPoint) {
                                _updateLocation(tappedPoint);
                              },

                              markers: {
                                Marker(
                                  markerId: const MarkerId("picked_loc"),
                                  position: _currentLatLng,
                                ),
                              },
                              gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                                Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
                              },
                              myLocationEnabled: true,
                              myLocationButtonEnabled: false,
                              zoomControlsEnabled: false,
                            ),
                          ),
                        ),

                        SizedBox(height: 24.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Cancel",
                                style: TextFontStyle.textStyle14w500c242424.copyWith(
                                  color: const Color(0xff5B6477),
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w600,
                                )),
                            GestureDetector(
                              onTap: () {
                                // Final result collection
                                debugPrint("--- SUBMITTING REPORT ---");
                                debugPrint("Place Name: $_addressName");
                                debugPrint("Latitude: ${_currentLatLng.latitude}");
                                debugPrint("Longitude: ${_currentLatLng.longitude}");

                                controller.lat.value = _currentLatLng.latitude.toString();
                                controller.long.value = _currentLatLng.longitude.toString();
                                controller.locationName.value = _addressName.toString();

                                NavigationService.navigateTo(Routes.newReport3Screen);
                              },
                              child: Image.asset(
                                AppImages.nextButton,
                                height: 56.h,
                                width: 132.w,
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}