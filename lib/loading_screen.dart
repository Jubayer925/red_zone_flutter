import 'package:aj_business26/features/bottom_nav/screen/bottom_nav_screen.dart';
import 'package:aj_business26/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'constants/app_constants.dart';
import 'features/onboarding_screen/presentation/onboarding_screen.dart';
import 'helpers/all_routes.dart';
import 'helpers/di.dart';
import 'helpers/navigation_service.dart';
import 'networks/dio/dio.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  Future<void> _handlePermissionsAndLocation() async {
    // Request location and notification permissions
    Map<Permission, PermissionStatus> statuses = await [
      Permission.location,
      Permission.notification,
    ].request();

    if (statuses[Permission.location]!.isGranted) {
      try {
        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);
        
        // Store in appData
        await appData.write(kKeySelectedLat, position.latitude);
        await appData.write(kKeySelectedLng, position.longitude);
        
        print("Location stored: ${position.latitude}, ${position.longitude}");
      } catch (e) {
        print("Error getting location: $e");
      }
    }
  }

  loadInitialData() async {
    await _handlePermissionsAndLocation();
    
    // Give some time for welcome screen/logo to show
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    bool isLoggedIn = appData.read(kKeyIsLoggedIn) ?? false;
    bool firstTime = appData.read(kKeyIsFirstTime) ?? true;

    if (isLoggedIn) {
      String token = appData.read(kKeyAccessToken) ?? "";
      DioSingleton.instance.update(token);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNav()),
      );
    } else if (firstTime) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    } else {
      NavigationService.navigateTo(Routes.loginScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const WelcomeScreen();
  }
}
