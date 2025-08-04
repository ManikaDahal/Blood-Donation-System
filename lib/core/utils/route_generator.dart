

import 'package:blood_donation_system/bookRequest.dart';
import 'package:blood_donation_system/bottomnavbar.dart';
import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/findDonor.dart';
import 'package:blood_donation_system/home.dart';
import 'package:blood_donation_system/login.dart';
import 'package:blood_donation_system/myRequest.dart';
import 'package:blood_donation_system/notificationPage.dart';
import 'package:blood_donation_system/profile.dart';
import 'package:blood_donation_system/signUp.dart';
import 'package:blood_donation_system/viewBloodRequest.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static navigateToPage(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.push(context,
        generateRoute(RouteSettings(name: route, arguments: arguments)));
  }

  static navigateToPageWithoutStack(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.pushAndRemoveUntil(
        context,
        generateRoute(RouteSettings(name: route, arguments: arguments)),
        (route) => false);
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      
         case Routes.findDonorRoute:
        return MaterialPageRoute(builder: (_) =>  FindDonor());
         case Routes.centerRoute:
          return MaterialPageRoute(builder: (_) =>  Center());
           case Routes.profileRoute:
          return MaterialPageRoute(builder: (_) =>  Profilepage());
          case Routes.notificationPageRoute:
          return MaterialPageRoute(builder: (_) =>  Notificationpage());
         case Routes.viewBloodRequestRoute:
          return MaterialPageRoute(builder: (_) => ViewBloodRequest());
         case Routes.bookRequestRoute:
         return MaterialPageRoute(builder: (_) =>  Bookrequest());
         
          //  print("Navigating to Homepage...");
       // return MaterialPageRoute(builder: (_) =>  Home());
         case Routes.signupRoute:
      return MaterialPageRoute(builder: (_) => const Signup());
      case Routes.myRequestRoute:
      return MaterialPageRoute(builder: (_) => RequestStatusPage());
       case Routes.buttomNavbarRoute:
      return MaterialPageRoute(builder: (_) => const BottomNavbar1());
      case Routes.homepageRoute:
      case Routes.homepageRoute:
      return MaterialPageRoute(builder: (_) => const HomePage());
       case Routes.loginRoute:
      return MaterialPageRoute(builder: (_) => const Login());
          
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                      child: Text('No route defined for ${settings.name}')),
                ));
    }
  }
}
