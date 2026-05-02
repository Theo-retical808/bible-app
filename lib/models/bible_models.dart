/// A book of the Bible with its asset folder name and display name.
class BibleBook {
  /// Display name, e.g. "Philippians"
  final String name;

  /// The folder name under assets/bible/by_chapter/, e.g. "50_Philippians"
  final String folderName;

  /// Number of chapters (derived from asset manifest at runtime)
  final int chapterCount;

  const BibleBook({
    required this.name,
    required this.folderName,
    required this.chapterCount,
  });

  /// Asset path for the full-book MD file
  String get bookAssetPath => 'assets/bible/by_book/$folderName.md';

  /// Asset path for a specific chapter (1-based)
  String chapterAssetPath(int chapter) {
    final padded = chapter.toString().padLeft(2, '0');
    return 'assets/bible/by_chapter/$folderName/Chapter_$padded.md';
  }

  bool get isOldTestament {
    final num = int.tryParse(folderName.split('_').first) ?? 0;
    return num <= 39;
  }
}

/// A parsed verse from a chapter MD file.
class BibleVerse {
  final int number;
  final String text;

  const BibleVerse({required this.number, required this.text});
}

/// A parsed chapter — header + list of verses.
class BibleChapter {
  final int number;
  final List<BibleVerse> verses;

  const BibleChapter({required this.number, required this.verses});

  String get reference => 'Chapter $number';
}

/// A single verse reference used for Verse of the Day.
class VerseOfTheDay {
  /// Folder name, e.g. "50_Philippians"
  final String folderName;

  /// 1-based chapter number
  final int chapter;

  /// 1-based verse number
  final int verse;

  /// Human-readable reference, e.g. "Philippians 4:6"
  final String displayRef;

  const VerseOfTheDay({
    required this.folderName,
    required this.chapter,
    required this.verse,
    required this.displayRef,
  });
}

/// 30 curated uplifting verses for mental health context.
const List<VerseOfTheDay> curatedVerses = [
  VerseOfTheDay(folderName: '50_Philippians', chapter: 4, verse: 6,  displayRef: 'Philippians 4:6'),
  VerseOfTheDay(folderName: '50_Philippians', chapter: 4, verse: 7,  displayRef: 'Philippians 4:7'),
  VerseOfTheDay(folderName: '50_Philippians', chapter: 4, verse: 13, displayRef: 'Philippians 4:13'),
  VerseOfTheDay(folderName: '19_Psalms',      chapter: 23, verse: 1, displayRef: 'Psalm 23:1'),
  VerseOfTheDay(folderName: '19_Psalms',      chapter: 46, verse: 1, displayRef: 'Psalm 46:1'),
  VerseOfTheDay(folderName: '19_Psalms',      chapter: 34, verse: 18,displayRef: 'Psalm 34:18'),
  VerseOfTheDay(folderName: '23_Isaiah',      chapter: 41, verse: 10,displayRef: 'Isaiah 41:10'),
  VerseOfTheDay(folderName: '23_Isaiah',      chapter: 40, verse: 31,displayRef: 'Isaiah 40:31'),
  VerseOfTheDay(folderName: '40_Matthew',     chapter: 11, verse: 28,displayRef: 'Matthew 11:28'),
  VerseOfTheDay(folderName: '40_Matthew',     chapter: 11, verse: 29,displayRef: 'Matthew 11:29'),
  VerseOfTheDay(folderName: '43_John',        chapter: 14, verse: 27,displayRef: 'John 14:27'),
  VerseOfTheDay(folderName: '43_John',        chapter: 16, verse: 33,displayRef: 'John 16:33'),
  VerseOfTheDay(folderName: '45_Romans',      chapter: 8,  verse: 28, displayRef: 'Romans 8:28'),
  VerseOfTheDay(folderName: '45_Romans',      chapter: 8,  verse: 38, displayRef: 'Romans 8:38'),
  VerseOfTheDay(folderName: '47_II_Corinthians', chapter: 12, verse: 9, displayRef: '2 Corinthians 12:9'),
  VerseOfTheDay(folderName: '48_Galatians',   chapter: 6,  verse: 9,  displayRef: 'Galatians 6:9'),
  VerseOfTheDay(folderName: '49_Ephesians',   chapter: 6,  verse: 10, displayRef: 'Ephesians 6:10'),
  VerseOfTheDay(folderName: '60_I_Peter',     chapter: 5,  verse: 7,  displayRef: '1 Peter 5:7'),
  VerseOfTheDay(folderName: '20_Proverbs',    chapter: 3,  verse: 5,  displayRef: 'Proverbs 3:5'),
  VerseOfTheDay(folderName: '20_Proverbs',    chapter: 3,  verse: 6,  displayRef: 'Proverbs 3:6'),
  VerseOfTheDay(folderName: '24_Jeremiah',    chapter: 29, verse: 11, displayRef: 'Jeremiah 29:11'),
  VerseOfTheDay(folderName: '19_Psalms',      chapter: 121, verse: 1, displayRef: 'Psalm 121:1'),
  VerseOfTheDay(folderName: '19_Psalms',      chapter: 121, verse: 2, displayRef: 'Psalm 121:2'),
  VerseOfTheDay(folderName: '58_Hebrews',     chapter: 13, verse: 5,  displayRef: 'Hebrews 13:5'),
  VerseOfTheDay(folderName: '59_James',       chapter: 1,  verse: 2,  displayRef: 'James 1:2'),
  VerseOfTheDay(folderName: '59_James',       chapter: 1,  verse: 3,  displayRef: 'James 1:3'),
  VerseOfTheDay(folderName: '66_Revelation_of_John', chapter: 21, verse: 4, displayRef: 'Revelation 21:4'),
  VerseOfTheDay(folderName: '19_Psalms',      chapter: 55, verse: 22, displayRef: 'Psalm 55:22'),
  VerseOfTheDay(folderName: '34_Nahum',       chapter: 1,  verse: 7,  displayRef: 'Nahum 1:7'),
  VerseOfTheDay(folderName: '36_Zephaniah',   chapter: 3,  verse: 17, displayRef: 'Zephaniah 3:17'),
];

VerseOfTheDay getTodaysVerseRef() {
  final dayOfYear =
      DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
  return curatedVerses[dayOfYear % curatedVerses.length];
}
