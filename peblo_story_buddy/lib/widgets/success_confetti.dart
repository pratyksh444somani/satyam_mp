import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

class SuccessConfetti extends StatefulWidget {
  const SuccessConfetti({super.key});

  @override
  State<SuccessConfetti> createState() =>
      _SuccessConfettiState();
}

class _SuccessConfettiState
    extends State<SuccessConfetti> {
  late ConfettiController controller;

  @override
  void initState() {
    super.initState();

    controller = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    controller.play();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ConfettiWidget(
      confettiController: controller,
      blastDirectionality:
          BlastDirectionality.explosive,
      shouldLoop: false,
      numberOfParticles: 25,
    );
  }
}