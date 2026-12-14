import 'package:shared_preferences/shared_preferences.dart';
import '../models/travel_note.dart';

class LocalStorageService {
  static const String _favoritesKey = 'sacurasah_favorites';
  static const String _notesKey = 'sacurasah_notes';

  // --- FAVORIT / BOOKMARK ---
  Future<List<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  Future<bool> toggleFavorite(String waterfallId) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_favoritesKey) ?? [];
    bool isNowFavorite;
    if (ids.contains(waterfallId)) {
      ids.remove(waterfallId);
      isNowFavorite = false;
    } else {
      ids.add(waterfallId);
      isNowFavorite = true;
    }
    await prefs.setStringList(_favoritesKey, ids);
    return isNowFavorite;
  }

  // --- CATATAN PERJALANAN (CRUD) ---
  Future<List<TravelNote>> getNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_notesKey) ?? [];
    return rawList.map((item) => TravelNote.fromJson(item)).toList();
  }

  Future<void> saveNote(TravelNote note) async {
    final prefs = await SharedPreferences.getInstance();
    final notes = await getNotes();
    final existingIndex = notes.indexWhere((n) => n.id == note.id);
    if (existingIndex >= 0) {
      notes[existingIndex] = note; // Update
    } else {
      notes.insert(0, note); // Create
    }
    await prefs.setStringList(
      _notesKey,
      notes.map((n) => n.toJson()).toList(),
    );
  }

  Future<void> deleteNote(String noteId) async {
    final prefs = await SharedPreferences.getInstance();
    final notes = await getNotes();
    notes.removeWhere((n) => n.id == noteId);
    await prefs.setStringList(
      _notesKey,
      notes.map((n) => n.toJson()).toList(),
    );
  }
}