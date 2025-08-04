
import 'package:blood_donation_system/chatpage.dart';
import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:blood_donation_system/home.dart';
import 'package:blood_donation_system/profile.dart';
import 'package:blood_donation_system/searchPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomNavbar1 extends StatefulWidget {
  const BottomNavbar1({super.key});

  @override
  State<BottomNavbar1> createState() => _BottomNavbar1State();
}

class _BottomNavbar1State extends State<BottomNavbar1> {
  PageController pageController = PageController();
  int index = 0;

  List<BottomNavigationBarItem> bottomNavItemList = [
    const BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
    
    const BottomNavigationBarItem(icon: Icon(Icons.person_outlined), label: ''),
  ];

  List<Widget> widgets = [
    const HomePage(),
    
    const Profilepage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        controller: pageController,
        children: widgets,
        onPageChanged: (value) {
          setState(() {
            index = value;
          });
        },
      ),
      bottomNavigationBar: Theme(
        data: ThemeData(splashFactory: NoSplash.splashFactory),
        child: BottomNavigationBar(
          items: bottomNavItemList,
          elevation: 2,
          currentIndex: index,
          backgroundColor: Colors.white,
          unselectedItemColor: greyColor,
          selectedItemColor: primaryColor,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          onTap: (value) {
            setState(() {
              index = value;
              pageController.jumpToPage(value);
            });
          },
        ),
      ),
    );
  }
}