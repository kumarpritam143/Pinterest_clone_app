class SavedPinsStore {
  static final List<Map<String, dynamic>> savedPins = [];

  static bool isSaved(String id) {
    return savedPins.any((p) => p['id'] == id);
  }

  static void toggleSave(Map<String, dynamic> photo) {
    final index =
    savedPins.indexWhere((p) => p['id'] == photo['id']);

    if (index >= 0) {
      savedPins.removeAt(index);
    } else {
      savedPins.add(photo);
    }
  }
}
