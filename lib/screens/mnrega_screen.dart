import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'mnrega_detail_screen.dart';

class MnregaScreen extends StatefulWidget {
  const MnregaScreen({super.key});

  @override
  State<MnregaScreen> createState() => _MnregaScreenState();
}

class _MnregaScreenState extends State<MnregaScreen> {

  List mnregaList = [];
  List filteredList = [];
  List districts = ["All"];

  bool loading = true;

  String selectedDistrict = "All";

  final String apiUrl =
      "https://opensheet.elk.sh/132wAq7oAt_hqvhEl9X1c82gzUd9wnMQrh-0VCrJvnKM/data";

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
      districtSet.add(item["District Name"]);
    }

    setState(() {
      mnregaList = data;
      filteredList = data;
      districts = districtSet.toList();
      loading = false;
    });
  }

  void filterDistrict(String district) {

    List results = mnregaList;

    if (district != "All") {
      results = results
          .where((item) => item["District Name"] == district)
          .toList();
    }

    setState(() {
      filteredList = results;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("MNREGA Dashboard"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),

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

                filterDistrict(selectedDistrict);
              },

              decoration: const InputDecoration(
                labelText: "Filter by District",
                border: OutlineInputBorder(),
              ),
            ),
          ),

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
                            data["District Name"],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            "Workers: ${data["Total No of Workers"]}\nAvg Wage: ₹${data["Average Wage rate per day per person"]}",
                          ),

                          trailing: const Icon(Icons.arrow_forward_ios),

                          onTap: () {

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    MnregaDetailScreen(data: data),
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