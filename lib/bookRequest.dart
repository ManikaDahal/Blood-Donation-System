import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:blood_donation_system/core/utils/display_snackbar.dart';
import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/core/utils/route_generator.dart';
import 'package:blood_donation_system/core/utils/string_utils.dart';
import 'package:blood_donation_system/widgets/custom_dropDown.dart';
import 'package:blood_donation_system/widgets/custom_textformfield.dart';
import 'package:blood_donation_system/widgets/custom_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Bookrequest extends StatefulWidget {
  const Bookrequest({super.key});

  @override
  State<Bookrequest> createState() => _BookrequestState();
}

class _BookrequestState extends State<Bookrequest> {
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
  final List<String> genderList = ['Male', 'Female', 'Other'];
  final List<String> bloodGroupList = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];
  final List<String> statusList = ['Pending', 'Approved', 'Rejected'];

  String? selectedBloodType;
  String? selectedBloodGroup;
  String? selectedStatus;
  String? gender;
  String? name, phone, dob, lastDonationDate, location, remarks, hospital;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            RouteGenerator.navigateToPageWithoutStack(
              context,
              Routes.buttomNavbarRoute,
            );
          },
          icon: Icon(Icons.arrow_back_ios, color: whiteColor),
        ),
        title: Text(RequestStr, style: TextStyle(color: whiteColor)),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  CustomDropdown(
                    labelText: "Select Blood Type Needed",
                    dropDownItemList: bloodTypes,
                    value: selectedBloodType,
                    onChanged: (value) {
                      setState(() {
                        selectedBloodType = value;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  CustomTextformfield(
                    labelText: "Patient Name",
                    onChanged: (value) => name = value,
                    validator:
                        (value) =>
                            (value == null || value.isEmpty)
                                ? "Enter patient name"
                                : null,
                  ),
                  const SizedBox(height: 10),

                  CustomTextformfield(
                    labelText: "Hospital Name",
                    onChanged: (value) => hospital = value,
                    validator:
                        (value) =>
                            (value == null || value.isEmpty)
                                ? "Enter hospital name"
                                : null,
                  ),
                  const SizedBox(height: 10),

                  CustomTextformfield(
                    labelText: phoneStr,
                    keyboardType: TextInputType.phone,
                    onChanged: (value) => phone = value,
                    validator:
                        (value) =>
                            (value == null || value.isEmpty)
                                ? phonevalidation
                                : null,
                  ),
                  const SizedBox(height: 10),

                  CustomTextformfield(
                    labelText: dobStr,
                    onChanged: (value) => dob = value,
                    validator:
                        (value) =>
                            (value == null || value.isEmpty)
                                ? "Enter date of birth"
                                : null,
                  ),
                  const SizedBox(height: 10),

                  CustomTextformfield(
                    labelText: lastDonationStr,
                    onChanged: (value) => lastDonationDate = value,
                    validator:
                        (value) =>
                            (value == null || value.isEmpty)
                                ? donationDatePlaceStr
                                : null,
                  ),
                  const SizedBox(height: 10),

                  CustomDropdown(
                    labelText: genderStr,
                    dropDownItemList: genderList,
                    validator:
                        (value) => value == null ? genderValidationStr : null,
                    onChanged: (value) => setState(() => gender = value),
                  ),

                  const SizedBox(height: 10),
                  CustomDropdown(
                    labelText: bloodGroupStr,
                    dropDownItemList: bloodGroupList,
                    validator:
                        (value) =>
                            value == null ? bloodGroupValidationStr : null,
                    onChanged:
                        (value) => setState(() => selectedBloodGroup = value),
                  ),

                  const SizedBox(height: 10),
                  CustomTextformfield(
                    labelText: locationStr,
                    onChanged: (value) => location = value,
                    validator:
                        (value) =>
                            (value == null || value.isEmpty)
                                ? locationvalidationStr
                                : null,
                  ),
                  const SizedBox(height: 10),

                  CustomTextformfield(
                    labelText: remarksStr,
                    onChanged: (value) => remarks = value,
                    validator:
                        (value) =>
                            (value == null || value.isEmpty)
                                ? remarkvalidationStr
                                : null,
                  ),

                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Perform submission
                        var data = {
                          "patient_name": name,
                          "hospital": hospital,
                          "phone": phone,
                          "dob": dob,
                          "last_donation": lastDonationDate,
                          "gender": gender,
                          "blood_type_needed": selectedBloodType,
                          "blood_group": selectedBloodGroup,
                          "status": "pending",
                          "location": location,
                          "remarks": remarks,
                          "created_at": DateTime.now().toIso8601String(),
                        };
                        try {
                          FirebaseFirestore firestore =
                              FirebaseFirestore.instance;
                          firestore.collection("BookRequest").add(data);
                          DisplaySnackbar.show(context, requestSuccessfulStr);
                        } catch (e) {
                          DisplaySnackbar.show(context, failedStr);
                        }
                      }
                    },
                    icon: Icon(Icons.check_circle_outline,color: whiteColor,),
                    label: Text(submitStr, style: TextStyle(fontSize: 16,color: whiteColor)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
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
