import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EligibilityScreen extends StatefulWidget {
  const EligibilityScreen({super.key});

  @override
  State<EligibilityScreen> createState() => _EligibilityScreenState();
}

class _EligibilityScreenState extends State<EligibilityScreen> {

  final ageController = TextEditingController();
  final incomeController = TextEditingController();

  String gender = "Male";
  String occupation = "Worker";

  List<Map<String,String>> schemes = [];

  void checkEligibility(){

    int age = int.tryParse(ageController.text) ?? 0;
    int income = int.tryParse(incomeController.text) ?? 0;

    List<Map<String,String>> result = [];

    // Ladli Behna Yojana
    if(gender == "Female" && age >=21 && age <=60 && income <=250000){
      result.add({
        "name":"मुख्यमंत्री लाड़ली बहना योजना",
        "apply":
        "1. ग्राम पंचायत जाएं\n"
        "2. आवेदन फॉर्म भरें\n"
        "3. आधार और बैंक खाता दें",
        "link":"https://cmladlibahna.mp.gov.in"
      });
    }

    // PM Kisan
    if(occupation == "Farmer"){
      result.add({
        "name":"प्रधानमंत्री किसान सम्मान निधि",
        "apply":
        "1. PM Kisan portal पर जाएं\n"
        "2. किसान पंजीकरण करें\n"
        "3. आधार और भूमि विवरण दें",
        "link":"https://pmkisan.gov.in"
      });
    }

    // Ayushman Bharat
    if(income <=250000){
      result.add({
        "name":"आयुष्मान भारत योजना",
        "apply":
        "1. PMJAY वेबसाइट पर पात्रता जांचें\n"
        "2. CSC केंद्र से कार्ड बनवाएं",
        "link":"https://pmjay.gov.in"
      });
    }

    // PMAY
    if(income <=300000){
      result.add({
        "name":"प्रधानमंत्री आवास योजना",
        "apply":
        "1. PMAY portal पर आवेदन करें\n"
        "2. आधार और आय प्रमाण जमा करें",
        "link":"https://pmaymis.gov.in"
      });
    }

    // Old Age Pension
    if(age >=60){
      result.add({
        "name":"वृद्धावस्था पेंशन योजना",
        "apply":
        "1. पंचायत कार्यालय में आवेदन करें\n"
        "2. आधार और बैंक खाता जमा करें",
        "link":"https://socialsecurity.mp.gov.in"
      });
    }

    // MGNREGA
    if(age >=18){
      result.add({
        "name":"मनरेगा रोजगार योजना",
        "apply":
        "1. ग्राम पंचायत में जॉब कार्ड बनवाएं",
        "link":"https://nrega.nic.in"
      });
    }

    // Scholarship
    if(occupation == "Student" && income <=200000){
      result.add({
        "name":"राष्ट्रीय छात्रवृत्ति योजना",
        "apply":
        "1. NSP portal पर आवेदन करें\n"
        "2. कॉलेज और आय प्रमाण जमा करें",
        "link":"https://scholarships.gov.in"
      });
    }

    setState(() {
      schemes = result;
    });

  }

  void openLink(String url) async{
    final Uri uri = Uri.parse(url);
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("योजना पात्रता जांच"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Age",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:10),

            TextField(
              controller: incomeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Income",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height:10),

            DropdownButtonFormField(
              value: gender,
              items: ["Male","Female"]
              .map((e)=>DropdownMenuItem(value:e,child:Text(e)))
              .toList(),
              onChanged:(value){
                setState(() {
                  gender = value!;
                });
              },
              decoration: const InputDecoration(labelText:"Gender"),
            ),

            const SizedBox(height:10),

            DropdownButtonFormField(
              value: occupation,
              items: ["Worker","Farmer","Student"]
              .map((e)=>DropdownMenuItem(value:e,child:Text(e)))
              .toList(),
              onChanged:(value){
                setState(() {
                  occupation = value!;
                });
              },
              decoration: const InputDecoration(labelText:"Occupation"),
            ),

            const SizedBox(height:20),

            ElevatedButton(
              onPressed: checkEligibility,
              child: const Text("Check Eligibility"),
            ),

            const SizedBox(height:20),

            Expanded(
              child: ListView.builder(
                itemCount: schemes.length,
                itemBuilder: (context,index){

                  var scheme = schemes[index];

                  return Card(
                    child: ListTile(
                      title: Text(scheme["name"]!),
                      subtitle: Text(scheme["apply"]!),
                      trailing: IconButton(
                        icon: const Icon(Icons.open_in_new),
                        onPressed: (){
                          openLink(scheme["link"]!);
                        },
                      ),
                    ),
                  );

                },
              ),
            )

          ],
        ),
      ),
    );
  }
}