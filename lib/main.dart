import 'package:flutter/material.dart';
import 'screens/news_screen.dart';
import 'screens/chatbot_screen.dart';
import 'screens/eligibility_screen.dart';
import 'screens/grievance_screen.dart';
import 'screens/ration_screen.dart';
import 'screens/mnrega_screen.dart';

void main() {
  runApp(const SatyamMPApp());
}

class SatyamMPApp extends StatelessWidget {
  const SatyamMPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Satyam MP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        primaryColor: const Color(0xFF6D4C41),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color cream = Color(0xFFFFF8E7);
  static const Color brown = Color(0xFF6D4C41);
  static const Color gold = Color(0xFFD4AF37);

  Widget menuCard(
      BuildContext context,
      String title,
      IconData icon,
      VoidCallback onTap) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),

        child: Container(
          padding: const EdgeInsets.all(18),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0,3),
              )
            ],
          ),

          child: Row(
            children: [

              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: gold.withOpacity(.2),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Icon(icon,color:brown,size:28),
              ),

              const SizedBox(width:16),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize:16,
                    fontWeight:FontWeight.w600,
                    color:brown
                  ),
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios,
                size:16,
                color:brown
              )

            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: cream,

      appBar: AppBar(
        backgroundColor: brown,
        centerTitle: true,
        elevation: 3,

        title: const Text(
          "Satyam MP",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: gold,
        child: const Icon(Icons.smart_toy,color:Colors.white),

        onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ChatbotScreen(),
            ),
          );
        },
      ),

      body: SingleChildScrollView(

        child: Padding(
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height:10),

              const Center(
                child: Text(
                  "नागरिक सेवा एवं योजना सहायता",
                  style: TextStyle(
                    fontSize:20,
                    fontWeight:FontWeight.bold,
                    color:brown
                  ),
                ),
              ),

              const SizedBox(height:30),

              // Scheme Eligibility
              menuCard(
                context,
                "योजना पात्रता जांच (Scheme Eligibility)",
                Icons.verified_user,
                (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EligibilityScreen(),
                    ),
                  );
                },
              ),

              // Complaint
              menuCard(
                context,
                "शिकायत दर्ज करें (Problems)",
                Icons.report_problem,
                (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GrievanceScreen(),
                    ),
                  );
                },
              ),

              // News
              menuCard(
                context,
                "समाचार और अलर्ट (News)",
                Icons.campaign,
                (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NewsScreen(),
                    ),
                  );
                },
              ),

              // MNREGA (3rd last)
              menuCard(
                context,
                "मनरेगा जॉब कार्ड ट्रैकर (MNREGA)",
                Icons.work,
                (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MnregaScreen(),
                    ),
                  );
                },
              ),

              // Ration Card (2nd last)
              menuCard(
                context,
                "राशन कार्ड और योजना खोज (Ration Card)",
                Icons.credit_card,
                (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RationScreen(),
                    ),
                  );
                },
              ),

              // Chatbot (Last)
              menuCard(
                context,
                "सहायता चैटबॉट (Chatbot)",
                Icons.smart_toy,
                (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ChatbotScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height:30),

              const Center(
                child: Text(
                  "Government Citizen Services Portal",
                  style: TextStyle(
                    fontSize:12,
                    color:Colors.black54
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}