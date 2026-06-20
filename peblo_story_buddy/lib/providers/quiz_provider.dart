import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedAnswerProvider =
    StateProvider<String?>((ref) => null);

final quizCompletedProvider =
    StateProvider<bool>((ref) => false);

final wrongAnswerProvider =
    StateProvider<bool>((ref) => false);