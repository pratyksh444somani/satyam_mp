import 'package:flutter/material.dart';

class RationDetailScreen extends StatelessWidget {

  final Map data;

  const RationDetailScreen({super.key, required this.data});

  Widget buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        children: [

          Expanded(
            flex: 4,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            flex: 6,
            child: Text(value),
          ),

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Ration Card Details"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: ListView(

          children: [

            Text(
              data["Head Name"] ?? "",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            buildRow("Ration Card No", data["Ration Card No"] ?? "-"),
            buildRow("District", data["District"] ?? "-"),
            buildRow("Block", data["Block"] ?? "-"),
            buildRow("Village", data["Village"] ?? "-"),
            buildRow("Members", data["Members"] ?? "-"),
            buildRow("Category", data["Category"] ?? "-"),
            buildRow("Aadhaar Linked", data["Aadhaar Linked"] ?? "-"),
            buildRow("Mobile Number", data["Mobile Number"] ?? "-"),
            buildRow("FPS Shop", data["FPS Shop"] ?? "-"),
            buildRow("Monthly Grain", data["Monthly Grain (kg)"] ?? "-"),
            buildRow("Rice", data["Monthly Rice (kg)"] ?? "-"),
            buildRow("Wheat", data["Monthly Wheat (kg)"] ?? "-"),
            buildRow("Kerosene", data["Kerosene (litres)"] ?? "-"),
            buildRow("Status", data["Status"] ?? "-"),

          ],
        ),
      ),
    );
  }
}