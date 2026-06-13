import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'ration_detail_screen.dart';

class RationScreen extends StatefulWidget {
  const RationScreen({super.key});

  @override
  State<RationScreen> createState() => _RationScreenState();
}

class _RationScreenState extends State<RationScreen> {

  List rationList = [];
  List filteredList = [];
  List districts = ["All"];

  bool loading = true;

  String selectedDistrict = "All";

  TextEditingController nameController = TextEditingController();

  final String apiUrl =
      "https://opensheet.elk.sh/1BPwLTiZH9nzvcXN9IiV1J3-pJvLW7L8u9en6d-9rkes/ration";

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future fetchData() async {

    final response = await http.get(Uri.parse(apiUrl));
    final data = jsonDecode(response.body);

    Set<String> districtSet = {"All"};

    for (var item in data) {
      districtSet.add(item["District"]);
    }

    setState(() {
      rationList = data;
      filteredList = data;
      districts = districtSet.toList();
      loading = false;
    });
  }

  void applyFilter() {

    List results = rationList;

    if (selectedDistrict != "All") {
      results = results
          .where((item) => item["District"] == selectedDistrict)
          .toList();
    }

    if (nameController.text.isNotEmpty) {
      results = results.where((item) {

        final name = item["Head Name"]
            .toString()
            .toLowerCase();

        return name.contains(
            nameController.text.toLowerCase());

      }).toList();
    }

    setState(() {
      filteredList = results;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Ration Card Search"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),

            child: TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: "Search by Name",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => applyFilter(),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),

            child: DropdownButtonFormField(

              value: selectedDistrict,

              items: districts.map((district) {

                return DropdownMenuItem(
                  value: district,
                  child: Text(district),
                );

              }).toList(),

              onChanged: (value) {

                setState(() {
                  selectedDistrict = value.toString();
                });

                applyFilter();
              },

              decoration: const InputDecoration(
                labelText: "Filter by District",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(

            child: loading
                ? const Center(child: CircularProgressIndicator())

                : ListView.builder(

                    itemCount: filteredList.length,

                    itemBuilder: (context,index){

                      var data = filteredList[index];

                      return Card(

                        margin: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6),

                        child: ListTile(

                          title: Text(
                            data["Head Name"],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            "Card: ${data["Ration Card No"]}\nDistrict: ${data["District"]}",
                          ),

                          trailing: Text(data["Status"]),

                          onTap: () {

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    RationDetailScreen(data: data),
                              ),
                            );

                          },
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}