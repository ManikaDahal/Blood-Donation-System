import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:blood_donation_system/core/utils/display_snackbar.dart';
import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/core/utils/route_generator.dart';
import 'package:blood_donation_system/core/utils/spin_kit.dart';
import 'package:blood_donation_system/core/utils/string_utils.dart';
import 'package:blood_donation_system/widgets/custom_dropDown.dart';
import 'package:blood_donation_system/widgets/custom_elevatedButton.dart';
import 'package:blood_donation_system/widgets/custom_inkwell.dart';
import 'package:blood_donation_system/widgets/custom_text.dart';
import 'package:blood_donation_system/widgets/custom_textformfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For SystemNavigator.pop

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final List<String> genderList = ['Male', 'Female', 'Other'];

  final List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailAddressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool loader = false;
  bool visible = false;
  bool isTermsAndConditionedAgreed = false;
  String? selectedBloodGroup;
  String? gender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ui(),
          loader ? Loader.backdropFilter(context) : const SizedBox(),
        ],
      ),
    );
  }

  Widget ui() => SafeArea(
    child: Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: greyColor,
                child: IconButton(
                  onPressed: () {
                     SystemNavigator.pop(); // This exits the app
                  },
                  
                  icon: Icon(Icons.arrow_back_ios),
                ),
              ),

              SizedBox(height: 20),
              Center(
                child: CustomText(
                  data: createAccountStr,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              CustomText(
                data: nameStr,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              CustomTextformfield(
                controller: _nameController,
                hintText: namePlaceStr,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return validateNameStr;
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              CustomText(
                data: emailAddressStr,
                fontSize: 20,
                fontWeight: FontWeight.bold,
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
              SizedBox(height: 10),
              CustomText(
                data: passwordStr,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              CustomTextformfield(
                obscureText: visible ? false : true,
                controller: _passwordController,
                hintText: passwordPlaceStr,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return validatePasswordStr;
                  }
                  return null;
                },
                suffixIcon: IconButton(
                  color: blackColor,
                  onPressed: () {
                    setState(() {
                      visible = !visible;
                    });
                  },
                  icon:
                      visible
                          ? Icon(Icons.visibility_outlined)
                          : Icon(Icons.visibility_off_outlined),
                ),
              ),
              SizedBox(height: 10),

              CustomDropdown(
                labelText: genderStr,
                dropDownItemList: genderList,
                validator:
                    (value) => value == null ? genderValidationStr : null,
                onChanged: (value) => setState(() => gender = value),
              ),

              SizedBox(height: 10),
              CustomText(
                data: addressStr,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              CustomTextformfield(
                controller: _addressController,
                hintText: addressPlaceStr,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return validateAddressStr;
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              CustomText(
                data: contactStr,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),

              CustomTextformfield(
                keyboardType: TextInputType.phone,
                controller: _contactController,
                hintText: contactPlaceStr,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return validateContactStr;
                  }
                  return null;
                },
              ),
              CustomDropdown(
                labelText: bloodGroupStr,
                dropDownItemList: bloodTypes,
                validator:
                    (value) => value == null ? bloodGroupValidationStr : null,
                onChanged:
                    (value) => setState(() => selectedBloodGroup = value),
              ),

              Row(
                children: [
                  Checkbox(
                    value: isTermsAndConditionedAgreed,
                    onChanged: (bool? value) {
                      setState(() {
                        isTermsAndConditionedAgreed = value! ? true : false;
                      });
                    },
                  ),
                  CustomText(data: agreeTermsAndConditionStr),
                  Spacer(),
                ],
              ),
              SizedBox(height: 15),
              CustomElevatedbutton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (!isTermsAndConditionedAgreed) {
                      DisplaySnackbar.show(
                        context,
                        notAgreedToTermsAndConditionsMessage,
                      );
                    } else {
                      setState(() {
                        loader = true; // Show loader
                      });
                      String name = _nameController.text.trim();
                      String email = _emailAddressController.text.trim();
                      String password = _passwordController.text.trim();
                      String contact = _contactController.text.trim();
                      String address = _addressController.text.trim();

                      Future.delayed(const Duration(seconds: 2), () async {
                        var data = {
                          "name": name,
                          "email": email,
                          "password": password,
                          "contact": contact,
                          "gender": gender,
                          "bloodGroup": selectedBloodGroup,
                          "address": address,
                          "role": "User",
                        };
                        try {
                          FirebaseFirestore firestore =
                              FirebaseFirestore.instance;
                          firestore
                              .collection("Signup")
                              .where("email", isEqualTo: email)
                              .get()
                              .then((value) async {
                                if (value.docs.isNotEmpty) {
                                  setState(() {
                                    loader = false;
                                  });
                                  DisplaySnackbar.show(
                                    context,
                                    alreadyExistsStr,
                                  );
                                } else {
                                  await firestore
                                      .collection("Signup")
                                      .add(data);

                                  setState(() {
                                    loader = false;
                                  });
                                  RouteGenerator.navigateToPage(
                                    context,
                                    Routes.buttomNavbarRoute,
                                  );
                                  DisplaySnackbar.show(
                                    context,
                                    signupSuccessfullyStr,
                                  );
                                }
                              });
                        } catch (e) {
                          setState(() {
                            loader = false;
                          });
                          DisplaySnackbar.show(context, failedStr);
                        }
                      });
                    }
                  }
                  ;
                },
                child: Text(registerStr, style: TextStyle(color: Colors.white)),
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomElevatedbutton(
                    onPressed: () {},
                    width: MediaQuery.of(context).size.width * 0.25,
                    backgroundColor: Colors.white,
                    child: Image.asset("assets/images/google_logo.png"),
                  ),
                  SizedBox(width: 30),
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
                children: [
                  Spacer(),
                  CustomText(data: alreadyHaveAccountStr),
                  CustomInkwell(
                    child: CustomText(data: loginStr, color:primaryColor),
                    onTap: () {
                      RouteGenerator.navigateToPage(context, Routes.loginRoute);
                    },
                  ),
                  Spacer(),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
