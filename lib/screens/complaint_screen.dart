import 'package:flutter/material.dart';
import 'grievance_screen.dart';

class ComplaintsListScreen extends StatelessWidget {
  const ComplaintsListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    var complaints = GrievanceScreen.complaints;

    return Scaffold(
      appBar: AppBar(title: const Text("दर्ज शिकायतें")),

      body: complaints.isEmpty
          ? const Center(child: Text("कोई शिकायत दर्ज नहीं है"))
          : ListView.builder(
              itemCount: complaints.length,
              itemBuilder: (context, index) {

                var c = complaints[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(c.text),
                    subtitle: Text("ID: ${c.id}\nName: ${c.name}"),
                  ),
                );
              },
            ),
    );
  }
}