import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood_entry.dart';

final moodProvider =
    StateNotifierProvider<MoodNotifier, List<MoodEntry>>((ref) {
  return MoodNotifier();
});

final todaysMoodProvider = Provider<MoodEntry?>((ref) {
  final moods = ref.watch(moodProvider);
  final now = DateTime.now();
  try {
    return moods.firstWhere(
      (m) =>
          m.timestamp.year == now.year &&
          m.timestamp.month == now.month &&
          m.timestamp.day == now.day,
    );
  } catch (_) {
    return null;
  }
});

class MoodNotifier extends StateNotifier<List<MoodEntry>> {
  MoodNotifier() : super([]) {
    _loadMoods();
  }

  Future<void> _loadMoods() async {
    final prefs = await SharedPreferences.getInstance();
    final moodData = prefs.getStringList('moodEntries') ?? [];
    state = moodData.map((json) {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return MoodEntry(
        id: map['id'] as String,
        mood: MoodType.values[map['mood'] as int],
        timestamp: DateTime.parse(map['timestamp'] as String),
        note: map['note'] as String?,
      );
    }).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  Future<void> addMood(MoodType mood, {String? note}) async {
    final entry = MoodEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      mood: mood,
      timestamp: DateTime.now(),
      note: note,
    );

    // Remove existing entry for today if any
    final now = DateTime.now();
    final filtered = state.where((m) =>
        !(m.timestamp.year == now.year &&
            m.timestamp.month == now.month &&
            m.timestamp.day == now.day)).toList();

    state = [entry, ...filtered];
    await _saveMoods();
  }

  Future<void> _saveMoods() async {
    final prefs = await SharedPreferences.getInstance();
    final moodData = state.map((entry) {
      return jsonEncode({
        'id': entry.id,
        'mood': entry.mood.index,
        'timestamp': entry.timestamp.toIso8601String(),
        'note': entry.note,
      });
    }).toList();
    await prefs.setStringList('moodEntries', moodData);
  }

  List<MoodEntry> getMoodsForWeek() {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    return state.where((m) => m.timestamp.isAfter(weekAgo)).toList();
  }

  List<MoodEntry> getMoodsForMonth() {
    final now = DateTime.now();
    final monthAgo = now.subtract(const Duration(days: 30));
    return state.where((m) => m.timestamp.isAfter(monthAgo)).toList();
  }

  Map<MoodType, int> getMoodDistribution(List<MoodEntry> entries) {
    final distribution = <MoodType, int>{};
    for (final entry in entries) {
      distribution[entry.mood] = (distribution[entry.mood] ?? 0) + 1;
    }
    return distribution;
  }
}
