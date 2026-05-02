import 'mood_entry.dart';

class JournalEntry {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final MoodType? moodTag;

  JournalEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    DateTime? updatedAt,
    this.moodTag,
  }) : updatedAt = updatedAt ?? createdAt;

  JournalEntry copyWith({
    String? title,
    String? content,
    DateTime? updatedAt,
    MoodType? moodTag,
  }) {
    return JournalEntry(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      moodTag: moodTag ?? this.moodTag,
    );
  }
}
