import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/journal_entry.dart';
import '../models/mood_entry.dart';

final journalProvider =
    StateNotifierProvider<JournalNotifier, List<JournalEntry>>((ref) {
  return JournalNotifier();
});

final journalSearchProvider = StateProvider<String>((ref) => '');

final filteredJournalProvider = Provider<List<JournalEntry>>((ref) {
  final entries = ref.watch(journalProvider);
  final query = ref.watch(journalSearchProvider).toLowerCase();
  if (query.isEmpty) return entries;
  return entries
      .where((e) =>
          e.title.toLowerCase().contains(query) ||
          e.content.toLowerCase().contains(query))
      .toList();
});

class JournalNotifier extends StateNotifier<List<JournalEntry>> {
  JournalNotifier() : super([]) {
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('journalEntries') ?? [];
    state = data.map((json) {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return JournalEntry(
        id: map['id'] as String,
        title: map['title'] as String,
        content: map['content'] as String,
        createdAt: DateTime.parse(map['createdAt'] as String),
        updatedAt: DateTime.parse(map['updatedAt'] as String),
        moodTag: map['moodTag'] != null
            ? MoodType.values[map['moodTag'] as int]
            : null,
      );
    }).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> addEntry({
    required String title,
    required String content,
    MoodType? moodTag,
  }) async {
    final entry = JournalEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
      moodTag: moodTag,
    );
    state = [entry, ...state];
    await _saveEntries();
  }

  Future<void> updateEntry({
    required String id,
    required String title,
    required String content,
    MoodType? moodTag,
  }) async {
    state = [
      for (final entry in state)
        if (entry.id == id)
          entry.copyWith(
            title: title,
            content: content,
            updatedAt: DateTime.now(),
            moodTag: moodTag,
          )
        else
          entry,
    ];
    await _saveEntries();
  }

  Future<void> deleteEntry(String id) async {
    state = state.where((e) => e.id != id).toList();
    await _saveEntries();
  }

  Future<void> _saveEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final data = state.map((entry) {
      return jsonEncode({
        'id': entry.id,
        'title': entry.title,
        'content': entry.content,
        'createdAt': entry.createdAt.toIso8601String(),
        'updatedAt': entry.updatedAt.toIso8601String(),
        'moodTag': entry.moodTag?.index,
      });
    }).toList();
    await prefs.setStringList('journalEntries', data);
  }

  List<JournalEntry> getEntriesForDate(DateTime date) {
    return state
        .where((e) =>
            e.createdAt.year == date.year &&
            e.createdAt.month == date.month &&
            e.createdAt.day == date.day)
        .toList();
  }
}
