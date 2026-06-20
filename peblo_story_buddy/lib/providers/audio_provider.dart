import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AudioState {
  idle,
  loading,
  playing,
  completed,
  error,
}

class AudioNotifier extends StateNotifier<AudioState> {
  AudioNotifier() : super(AudioState.idle);

  void loading() {
    state = AudioState.loading;
  }

  void playing() {
    state = AudioState.playing;
  }

  void completed() {
    state = AudioState.completed;
  }

  void error() {
    state = AudioState.error;
  }

  void reset() {
    state = AudioState.idle;
  }
}

final audioProvider =
    StateNotifierProvider<AudioNotifier, AudioState>(
  (ref) => AudioNotifier(),
);