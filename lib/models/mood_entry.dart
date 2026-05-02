enum MoodType {
  happy,
  sad,
  angry,
  tired,
  anxious,
  calm;

  String get emoji {
    switch (this) {
      case MoodType.happy:
        return '😊';
      case MoodType.sad:
        return '😢';
      case MoodType.angry:
        return '😠';
      case MoodType.tired:
        return '😴';
      case MoodType.anxious:
        return '😰';
      case MoodType.calm:
        return '😌';
    }
  }

  String get label {
    switch (this) {
      case MoodType.happy:
        return 'Happy';
      case MoodType.sad:
        return 'Sad';
      case MoodType.angry:
        return 'Angry';
      case MoodType.tired:
        return 'Tired';
      case MoodType.anxious:
        return 'Anxious';
      case MoodType.calm:
        return 'Calm';
    }
  }
}

class MoodEntry {
  final String id;
  final MoodType mood;
  final DateTime timestamp;
  final String? note;

  MoodEntry({
    required this.id,
    required this.mood,
    required this.timestamp,
    this.note,
  });
}
