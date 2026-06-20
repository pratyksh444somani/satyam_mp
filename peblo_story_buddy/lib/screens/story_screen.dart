import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/audio_provider.dart';
import '../constants/colors.dart';
import '../widgets/raga_widget.dart';
import '../services/tts_service.dart';
import '../widgets/quiz_card.dart';

class StoryScreen extends ConsumerStatefulWidget {
  const StoryScreen({super.key});

  @override
  ConsumerState<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends ConsumerState<StoryScreen> {
  final TtsService ttsService = TtsService();

  @override
  void initState() {
    super.initState();

    ttsService.initialize(
      onComplete: () {
        ref.read(audioProvider.notifier).completed();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFCF5),
              Color(0xFFFDF6FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 60,
                left: 20,
                child: Text(
                  "✨",
                  style: TextStyle(fontSize: 24),
                ),
              ),

              const Positioned(
                top: 150,
                right: 25,
                child: Text(
                  "⭐",
                  style: TextStyle(fontSize: 24),
                ),
              ),

              const Positioned(
                top: 380,
                left: 30,
                child: Text(
                  "🌟",
                  style: TextStyle(fontSize: 24),
                ),
              ),

              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Image.asset(
                        "assets/images/peblo_logo.png",
                        height: 40,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Text(
                        "Let's read together! 📚",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const RagaWidget(),

                    const SizedBox(height: 15),

                    Text(
                      "Hi, I'm Raga! 📖",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.purple,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Let's go on a magical story adventure!",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 30),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "⭐ Today's Story",
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.purple,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7EEFF),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: const Color(0xFFD9B8FF),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.08),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8D6FF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Center(
                              child: Text(
                                "⚙️",
                                style: TextStyle(
                                  fontSize: 50,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "The Lost Blue Gear",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.purple,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods...",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              height: 1.8,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        "📖 1 Story • ❓ 1 Quiz • ⭐ Fun Learning",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    Consumer(
                      builder: (context, ref, child) {
                        final state = ref.watch(audioProvider);

                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: Text(
                                switch (state) {
                                  AudioState.idle => "Tap to begin",
                                  AudioState.loading => "Preparing story...",
                                  AudioState.playing => "Raga is reading...",
                                  AudioState.completed => "Story complete! 🎉",
                                  AudioState.error => "Something went wrong",
                                },
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.purple,
                                ),
                              ),
                            ),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: state == AudioState.completed
                                    ? const Padding(
                                        padding: EdgeInsets.only(bottom: 25),
                                        child: QuizCard(),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    SizedBox(
                      width: double.infinity,
                      height: 72,
                      child: ElevatedButton(
                        onPressed: () async {
                          ref.read(audioProvider.notifier).loading();

                          await Future.delayed(
                            const Duration(milliseconds: 500),
                          );

                          ref.read(audioProvider.notifier).playing();

                          await ttsService.speak(
                            "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods",
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.purple,
                          foregroundColor: Colors.white,
                          elevation: 10,
                          shadowColor: Colors.deepPurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        child: Text(
                          "📖 Read Me A Story",
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}