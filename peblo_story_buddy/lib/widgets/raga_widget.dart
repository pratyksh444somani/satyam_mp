import 'package:flutter/material.dart';

class RagaWidget extends StatelessWidget {
  const RagaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.15),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Image.asset(
        'assets/images/raga_normal.png',
        height: 380,
        fit: BoxFit.contain,
      ),
    );
  }
}