import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {

  final TextEditingController controller = TextEditingController();

  List<Map<String, String>> messages = [];

  Future<void> sendMessage(String text) async {

    if(text.isEmpty) return;

    setState(() {
      messages.add({"user": text});
    });

    final response = await http.post(
      Uri.parse("http://10.0.2.2:5000/chat"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"message": text}),
    );

    final data = jsonDecode(response.body);

    setState(() {
      messages.add({"bot": data["response"]});
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("सहायता चैटबॉट"),
        backgroundColor: Colors.brown,
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {

                final msg = messages[index];

                if (msg.containsKey("user")) {
                  return Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.brown,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        msg["user"]!,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                } else {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(msg["bot"]!),
                    ),
                  );
                }
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Type your question...",
                    ),
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    sendMessage(controller.text);
                    controller.clear();
                  },
                )

              ],
            ),
          )

        ],
      ),
    );
  }
}