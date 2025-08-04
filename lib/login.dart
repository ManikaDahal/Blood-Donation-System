import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:blood_donation_system/core/utils/display_snackbar.dart';
import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/core/utils/route_generator.dart';
import 'package:blood_donation_system/core/utils/string_utils.dart';
import 'package:blood_donation_system/widgets/custom_elevatedButton.dart';
import 'package:blood_donation_system/widgets/custom_inkwell.dart';
import 'package:blood_donation_system/widgets/custom_text.dart';
import 'package:blood_donation_system/widgets/custom_textformfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  
  const Login({super.key});
  

  @override
  
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final TextEditingController _emailAddressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool visible = false;
  bool rememberMe = false;
  bool loader = false;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: greyColor,
                    child: IconButton(
                      onPressed: () {
                        RouteGenerator.navigateToPage(
                          context,
                          Routes.signupRoute,
                        );
                      },
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                  ),

                  SizedBox(height: 20),

                  Center(
                    child: CustomText(
                      data: welcomeBackStr,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomText(
                    data: emailAddressStr,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                  CustomTextformfield(
                    controller: _emailAddressController,
                    hintText: emailAddressPlaceStr,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return validateEmailAddressStr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  CustomText(
                    data: passwordStr,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                  CustomTextformfield(
                    controller: _passwordController,
                    hintText: passwordPlaceStr,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return validatePasswordStr;
                      }
                      return null;
                    },
                    obscureText: visible ? true : false,
                    suffixIcon: IconButton(
                      color: primaryColor,
                      onPressed: () {
                        setState(() {
                          visible = !visible;
                        });
                      },
                      icon:
                          visible
                              ? Icon(Icons.visibility_off_outlined)
                              : Icon(Icons.visibility_outlined),
                    ),
                  ),

                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: (bool? value) {
                          setState(() {
                            rememberMe = value! ? true : false;
                          });
                        },
                      ),
                      CustomText(
                        data: rememberMeStr,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                      Spacer(),
                      CustomInkwell(
                        onTap: () {
                          // RouteGenerator.navigateToPage(
                          //     context, Routes.forgotPasswordRoute);
                        },
                        child: CustomText(
                          data: forgetPasswordStr,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  CustomElevatedbutton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          loader = true;
                        });
                        String email = _emailAddressController.text.trim();
                        String password = _passwordController.text.trim();
                        Future.delayed(const Duration(seconds: 2), () async {
                          FirebaseFirestore firestore =
                              FirebaseFirestore.instance;
                          await firestore
                              .collection("Signup")
                              .where("email", isEqualTo: email)
                              .where("password", isEqualTo: password)
                              .get()
                              .then((value) async {
                                String userRole = value.docs[0].data()['role'];
                                 String userEmail = value.docs[0].data()['email'];
                                final SharedPreferences prefs =
                                    await SharedPreferences.getInstance();
                                await prefs.setString('role', userRole);
                                 await prefs.setString('email',userEmail);
                                 await prefs.setBool('isLoggedIn', true);
                                if (value.docs.isNotEmpty) {

                                  DisplaySnackbar.show(
                                    context,
                                    successfullyloggedinStr,
                                  );
                                  RouteGenerator.navigateToPage(
                                    context,
                                    Routes.buttomNavbarRoute,
                                  );
                                } else {
                                  DisplaySnackbar.show(context, invalidStr);
                                }
                              });
                        });
                      } else {
                        DisplaySnackbar.show(context, invalidStr);
                      }

                      //  RouteGenerator.navigateToPageWithoutStack(context, Routes.buttomNavbarRoute);
                    },
                    child: CustomText(data: loginStr, color: Colors.white),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: Divider()),
                      Text("Or"),
                      Expanded(child: Divider()),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomElevatedbutton(
                        onPressed: () {},
                        width: MediaQuery.of(context).size.width * 0.25,
                        backgroundColor: Colors.white,
                        child: Image.asset("assets/images/google_logo.png"),
                      ),
                      CustomElevatedbutton(
                        onPressed: () {},
                        width: MediaQuery.of(context).size.width * 0.25,
                        backgroundColor: Colors.white,
                        child: Image.asset(
                          "assets/images/facebook_logo.png",
                          height: 40,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(data: dontHaveAccountStr),
                      CustomInkwell(
                        child: CustomText(
                          data: registerStr,
                          color: primaryColor,
                        ),
                        onTap: () {
                          RouteGenerator.navigateToPage(
                            context,
                            Routes.signupRoute,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
