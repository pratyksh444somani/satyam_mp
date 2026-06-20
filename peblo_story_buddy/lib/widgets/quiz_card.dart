import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';
import '../constants/quiz_data.dart';
import '../models/quiz_model.dart';
import '../providers/quiz_provider.dart';
import 'success_confetti.dart';

class QuizCard extends ConsumerWidget {
  const QuizCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quiz = QuizModel.fromJson(quizJson);

    final selected = ref.watch(selectedAnswerProvider);
    final completed = ref.watch(quizCompletedProvider);
    final wrong = ref.watch(wrongAnswerProvider);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            quiz.question,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.purple,
            ),
          ),
          const SizedBox(height: 20),

          // Render Option Buttons
          ...quiz.options.map(
            (option) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (completed) return;

                    ref.read(selectedAnswerProvider.notifier).state = option;

                    if (option == quiz.answer) {
                      ref.read(quizCompletedProvider.notifier).state = true;
                      ref.read(wrongAnswerProvider.notifier).state = false;
                    } else {
                      HapticFeedback.heavyImpact();
                      ref.read(wrongAnswerProvider.notifier).state = true;
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selected == option
                        ? (option == quiz.answer ? Colors.green : Colors.red)
                        : Colors.white,
                    foregroundColor: selected == option
                        ? Colors.white
                        : Colors.black,
                    padding: const EdgeInsets.all(16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    option,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Shake Animation on Mistake
          if (wrong && !completed)
            TweenAnimationBuilder<double>(
              key: UniqueKey(), // Re-runs animation on state switch
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 400),
              builder: (context, value, child) {
                final double offset = math.sin(value * math.pi * 3) * 10;
                return Transform.translate(
                  offset: Offset(offset, 0),
                  child: child,
                );
              },
              child: Container(
                margin: const EdgeInsets.only(top: 10, bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "❌ Oops! Try Again",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          // Completion Panel
          if (completed)
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                    height: 15,
                    child: SuccessConfetti(),
                  ),
                  Text(
                    "🎉 SUCCESS!",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.green.shade700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const CircleAvatar(
                    radius: 38,
                    backgroundImage: AssetImage(
                      "assets/images/raga_happy.png",
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Great Job! You Did It!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Raga is smiling! 😊",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}