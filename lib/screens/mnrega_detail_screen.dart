import 'package:flutter/material.dart';

class MnregaDetailScreen extends StatelessWidget {

  final Map data;

  const MnregaDetailScreen({super.key, required this.data});

  Widget buildRow(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(value?.toString() ?? "-"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("MNREGA Worker Details"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: ListView(
          children: [

            Text(
              data["Worker Name"] ?? "",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            buildRow("District", data["District Name"]),
            buildRow("State", data["State Name"]),
            buildRow("Job Card", data["Job Card No"]),
            buildRow("Total Workers", data["Total No of Workers"]),
            buildRow("Households Worked", data["Total Households Worked"]),
            buildRow("Women Persondays", data["Women Persondays"]),
            buildRow("Average Wage", data["Average Wage rate per day per person"]),
            buildRow("Employment Days", data["Average days of employment provided per Household"]),
            buildRow("Total Expenditure", data["Total Exp"]),
            buildRow("SC Persondays", data["SC persondays"]),
            buildRow("ST Persondays", data["ST persondays"]),
          ],
        ),
      ),
    );
  }
}