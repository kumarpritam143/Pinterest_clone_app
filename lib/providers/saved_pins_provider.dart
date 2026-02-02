import 'package:flutter_riverpod/flutter_riverpod.dart';

class SavedPinsNotifier
    extends StateNotifier<List<Map<String, dynamic>>> {
  SavedPinsNotifier() : super([]);

  bool isSaved(String id) {
    return state.any((p) => p['id'] == id);
  }

  void toggle(Map<String, dynamic> photo) {
    final exists = state.any((p) => p['id'] == photo['id']);

    if (exists) {
      state = state.where((p) => p['id'] != photo['id']).toList();
    } else {
      state = [...state, photo];
    }
  }
}

final savedPinsProvider =
StateNotifierProvider<SavedPinsNotifier, List<Map<String, dynamic>>>(
      (ref) => SavedPinsNotifier(),
);
