import 'package:flutter/material.dart';
import 'dart:math';
import '../models/complaint_model.dart';
import 'complaint_screen.dart';

class GrievanceScreen extends StatefulWidget {
  const GrievanceScreen({super.key});

  static List<Complaint> complaints = [];

  @override
  State<GrievanceScreen> createState() => _GrievanceScreenState();
}

class _GrievanceScreenState extends State<GrievanceScreen> {

  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final complaintController = TextEditingController();

  void submitComplaint() {

    if (nameController.text.isEmpty ||
        mobileController.text.isEmpty ||
        complaintController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("कृपया सभी जानकारी भरें")),
      );
      return;
    }

    Random random = Random();
    String id = "MPG-${10000 + random.nextInt(90000)}";

    Complaint newComplaint = Complaint(
      id: id,
      name: nameController.text,
      mobile: mobileController.text,
      text: complaintController.text,
    );

    GrievanceScreen.complaints.add(newComplaint);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("शिकायत दर्ज हो गई"),
        content: Text("Complaint ID: $id"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );

    nameController.clear();
    mobileController.clear();
    complaintController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("शिकायत दर्ज करें"),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ComplaintsListScreen(),
                ),
              );
            },
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "नाम",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: mobileController,
              decoration: const InputDecoration(
                labelText: "मोबाइल नंबर",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: complaintController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "अपनी शिकायत लिखें",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submitComplaint,
                child: const Text("शिकायत सबमिट करें"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}