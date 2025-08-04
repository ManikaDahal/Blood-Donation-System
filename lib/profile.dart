import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/core/utils/route_generator.dart';
import 'package:blood_donation_system/core/utils/string_utils.dart';
import 'package:blood_donation_system/widgets/custom_profileOptionButton.dart';
import 'package:blood_donation_system/widgets/dialogue_box.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  bool isLoading = true;
  String? profilePhoto;
  String? role, email, contact, gender, address, bloodGroup, name;
  
  @override
  void initState() {
    super.initState();
    initializeProfile();
  }

  void initializeProfile() async {
    setState(() {
      isLoading = true;
    });
    await readRoleFromSharedPreferences(); // wait for email
    await readValueFromFirestore(); // then fetch user data
    setState(() {
      isLoading = false;
    });
  }

  readRoleFromSharedPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      email = prefs.getString("email");
       role = prefs.getString("role");

    });
  }

  readValueFromFirestore() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    await firestore
        .collection("Signup")
        .where("email", isEqualTo: email)
        .get()
        .then((value) async {
          if (value.docs.isNotEmpty) {
            setState(() {
              contact = value.docs[0].data()['contact'];
              bloodGroup = value.docs[0].data()['bloodGroup'];
              gender = value.docs[0].data()['gender'];
              address = value.docs[0].data()['address'];
              name = value.docs[0].data()['name'];
            });
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3F3),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            RouteGenerator.navigateToPageWithoutStack(
              context,
              Routes.buttomNavbarRoute,
            );
          },
          icon: Icon(Icons.arrow_back_ios),
        ),

        backgroundColor: Colors.redAccent,
        elevation: 0,
        title: const Text("Profile", style: TextStyle(color:whiteColor)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: whiteColor),
      ),
      body:isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.redAccent),
            ):
       SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Avatar
            Stack(
  children: [
    Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.redAccent, width: 3),
      ),
      child: CircleAvatar(
        radius: 50,
        backgroundImage: profilePhoto != null 
            ? NetworkImage(profilePhoto!)
            : const AssetImage('assets/images/profile.jpg') ,
      ),
    ),
    Positioned(
      bottom: 0,
      right: 0,
      child: GestureDetector(
        onTap: () {
          // Call your image picking function here
         
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          padding: const EdgeInsets.all(6),
          child: const Icon(
            Icons.edit,
            size: 18,
            color: Colors.red,
          ),
        ),
      ),
    ),
  ],
),

            const SizedBox(height: 14),
            Text(
              name ?? "User Name",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Blood Group: $bloodGroup",
                style: TextStyle(color: Colors.black),
              ),
            ),

            const SizedBox(height: 30),

            // Custom Info Boxes
            _InfoBox(
              icon: Icons.phone,
              title: "Phone Number",
              value: contact ?? "Not Provided",
            ),
            _InfoBox(
              icon: Icons.email,
              title: "Email",
              value: email ?? "Not Provided",
            ),
            _InfoBox(
              icon: Icons.location_on,
              title: "Location",
              value: address ?? "Not Provided",
            ),
            _InfoBox(
              icon: Icons.person,
              title: "Gender",
              value: gender ?? "Not Provided",
            ),

            const _InfoBox(
              icon: Icons.person_outline,
              title: "Bio",
              value: "Helping hands save lives 🩸",
            ),

            role != null && role == "admin"
                ? _InfoBox(
                  icon: Icons.person_outline,
                  title: "View",
                  value: "View Blood Requests",
                  onTap: () {
                    RouteGenerator.navigateToPageWithoutStack(
                      context,
                      Routes.viewBloodRequestRoute,
                    );
                  },
                )
                : SizedBox(),

            

            // Custom Settings & Logout
            GestureDetector(
            onTap: () {
              // Navigate to settings if needed
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: const [
                  Icon(Icons.settings, color: Colors.redAccent),
                  SizedBox(width: 16),
                  Text(
                    "Account Settings",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),

            CustomProfileOptionsButton(
              icon: Icons.exit_to_app,
              data: logoutStr,
              onPressed: () {
                DialogBox.showConfirmBox(
                  context: context,
                  title: logoutStr,
                  message: logoutConfirmStr,
                  onCancelPressed: () {},
                  onOkPressed: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.clear();
                    RouteGenerator.navigateToPageWithoutStack(
                      context,
                      Routes.loginRoute,
                      arguments: true,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const _InfoBox({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // 👈 handles the tap
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.redAccent),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
