import 'package:blood_donation_system/core/utils/route_const.dart';
import 'package:blood_donation_system/core/utils/route_generator.dart';
import 'package:blood_donation_system/core/utils/string_utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ViewBloodRequest extends StatefulWidget {
  const ViewBloodRequest({super.key});

  @override
  State<ViewBloodRequest> createState() => _ViewBloodRequestState();
}

class _ViewBloodRequestState extends State<ViewBloodRequest> {
  String? selectedBloodType;
  List<DocumentSnapshot> filteredRequests = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            RouteGenerator.navigateToPageWithoutStack(
              context,
              Routes.profileRoute,
            );
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        title: const Text(
          viewwRequestStr,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.grey[100]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection("BookRequest")
              .orderBy("created_at", descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No blood requests found."));
            }

            final allRequests = snapshot.data!.docs;

            filteredRequests = selectedBloodType == null
                ? allRequests
                : allRequests.where((doc) {
                    final bloodType = doc['blood_type_needed']?.toString().toLowerCase();
                    return bloodType == selectedBloodType?.toLowerCase();
                  }).toList();

            return ListView(
              padding: const EdgeInsets.all(12),
              children: [
                // 🔽 Dropdown to filter blood type
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Filter by Blood Type",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    value: selectedBloodType,
                    items: [
                      const DropdownMenuItem(
                          value: null, child: Text("All")),
                      ...["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]
                          .map((type) => DropdownMenuItem(
                                value: type,
                                child: Text(type),
                              ))
                          .toList(),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedBloodType = value;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10),

                if (filteredRequests.isEmpty)
                  const Center(child: Text("No requests match this blood type.")),

                ...filteredRequests.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;

                  String createdAt = "";
                  if (data["created_at"] is Timestamp) {
                    DateTime dt = (data["created_at"] as Timestamp).toDate();
                    createdAt = "${dt.year}-${dt.month}-${dt.day}";
                  }

                  final status = data["status"] ?? "pending";

                  return Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Patient: ${data["patient_name"] ?? 'N/A'}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red[700],
                            ),
                          ),
                          const SizedBox(height: 10),
                          _buildInfoRow("Hospital", data["hospital"]),
                          _buildInfoRow("Phone", data["phone"]),
                          _buildInfoRow("DOB", data["dob"]),
                          _buildInfoRow("Last Donation", data["last_donation"]),
                          _buildInfoRow("Gender", data["gender"]),
                          _buildInfoRow("Blood Type", data["blood_type_needed"]),
                          _buildInfoRow("Blood Group", data["blood_group"]),
                          _buildInfoRow("Location", data["location"]),
                          _buildInfoRow("Remarks", data["remarks"]),
                          _buildInfoRow("Status", status),
                          _buildInfoRow("Requested On", createdAt),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ElevatedButton(
                                onPressed: status == "pending"
                                    ? () => _updateStatus(
                                        context, doc.id, "Accepted")
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                ),
                                child: const Text(
                                  "Accept",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: status == "pending"
                                    ? () => _updateStatus(
                                        context, doc.id, "Rejected")
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.redAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                ),
                                child: const Text(
                                  "Reject",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$label:",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
          Expanded(
            child: Text(
              value?.toString() ?? "N/A",
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _updateStatus(BuildContext context, String docId, String newStatus) async {
    try {
      await FirebaseFirestore.instance
          .collection("BookRequest")
          .doc(docId)
          .update({"status": newStatus});

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Request $newStatus successfully"),
          backgroundColor: newStatus == "Accepted" ? Colors.green : Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to update status: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
