import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/core/utils/route_generator.dart';
import 'package:blood_donation_system/core/utils/string_utils.dart';
import 'package:blood_donation_system/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
     _checkLoginStatus();
    // //  Navigate after delay
    // Future.delayed(const Duration(seconds: 2), () {
    //   RouteGenerator.navigateToPage(context, Routes.signupRoute);
    // });
   
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
     String cleanedVersion = info.version.split('+').first;// Removes build number
    setState(() {
      _version = 'v$cleanedVersion';
    });
  }
  void _checkLoginStatus() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  await Future.delayed(const Duration(seconds: 2)); // splash delay

  if (isLoggedIn) {

     RouteGenerator.navigateToPage(context, Routes.buttomNavbarRoute);
  } else {
    RouteGenerator.navigateToPage(context, Routes.loginRoute);
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/splashScreen.png",
                  width: MediaQuery.of(context).size.width * 0.75,
                ),
                const SizedBox(height: 20),
                CustomText(
                  data: appNameStr,
                  color: primaryColor,
                  fontSize: 40,
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                _version,
                style: const TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
