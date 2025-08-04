import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/core/utils/route_generator.dart';
import 'package:blood_donation_system/core/utils/string_utils.dart';
import 'package:flutter/material.dart';

class FindDonor extends StatelessWidget {
  final List<Map<String, dynamic>> donors = [
    {
      "name": "Manika Dahal",
      "group": "A+",
      "location": "Banepa",
      "available": true,
    },
    {
      "name": "Puja Dahal",
      "group": "B+",
      "location": "Nala ",
      "available": true,
    },
    {
      "name": "Sushma Timalsina",
      "group": "O-",
      "location": "Panauti",
      "available": true,
    },
    {
      "name": "Sabina Niraula",
      "group": "O-",
      "location": "Sangha",
      "available": false,
    },
  ];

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
          icon: Icon(Icons.arrow_back_ios,color: whiteColor,),
        ),
        title: Text(donorStr,style: TextStyle(color: whiteColor),),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        itemCount: donors.length,
        itemBuilder: (context, index) {
          final Map<String, dynamic> donor = donors[index];

          return Card(
            margin: EdgeInsets.all(12),
            child: ListTile(
              leading: Icon(Icons.bloodtype, color: Colors.redAccent),
              title: Text(donor['name']),
              subtitle: Text("${donor['group']} • ${donor['location']}"),
              trailing: ElevatedButton(
                onPressed: donor['available'] ? () {} : null,
                child: Text(donor['available'] ? "Contact" : "Unavailable"),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      donor['available'] ? Colors.redAccent : Colors.grey,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
