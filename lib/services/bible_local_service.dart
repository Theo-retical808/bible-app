import 'package:flutter/services.dart' show rootBundle;
import '../models/bible_models.dart';

/// Reads and parses Bible content from the local MD assets.
/// No network required — everything is bundled with the app.
class BibleLocalService {
  BibleLocalService._();
  static final BibleLocalService instance = BibleLocalService._();

  // ─── Chapter parsing ───────────────────────────────────────────────────────

  /// Load and parse a chapter MD file into a [BibleChapter].
  ///
  /// Format:
  /// ```
  /// # Chapter 4
  ///
  /// 1. Verse text here.
  /// 2. Another verse.
  /// ```
  Future<BibleChapter> loadChapter(BibleBook book, int chapterNumber) async {
    final path = book.chapterAssetPath(chapterNumber);
    final raw = await rootBundle.loadString(path);
    return _parseChapter(chapterNumber, raw);
  }

  BibleChapter _parseChapter(int number, String raw) {
    final verses = <BibleVerse>[];
    for (final line in raw.split('\n')) {
      final trimmed = line.trim();
      // Match lines like "1. text" or "12. text"
      final match = RegExp(r'^(\d+)\.\s+(.+)$').firstMatch(trimmed);
      if (match != null) {
        verses.add(BibleVerse(
          number: int.parse(match.group(1)!),
          text: match.group(2)!.trim(),
        ));
      }
    }
    return BibleChapter(number: number, verses: verses);
  }

  // ─── Single verse ──────────────────────────────────────────────────────────

  /// Load a single verse by chapter + verse number.
  Future<BibleVerse?> loadVerse(
      BibleBook book, int chapter, int verseNumber) async {
    final chapterData = await loadChapter(book, chapter);
    try {
      return chapterData.verses
          .firstWhere((v) => v.number == verseNumber);
    } catch (_) {
      return null;
    }
  }

  // ─── Search ────────────────────────────────────────────────────────────────

  /// Search all chapters of a book for a keyword.
  /// Returns a list of (book, chapter, verse) matches.
  Future<List<SearchResult>> searchBook(BibleBook book, String query) async {
    final results = <SearchResult>[];
    final lower = query.toLowerCase();

    for (int c = 1; c <= book.chapterCount; c++) {
      try {
        final chapter = await loadChapter(book, c);
        for (final verse in chapter.verses) {
          if (verse.text.toLowerCase().contains(lower)) {
            results.add(SearchResult(
              book: book,
              chapter: c,
              verse: verse,
            ));
          }
        }
      } catch (_) {
        // Skip chapters that fail to load
      }
    }
    return results;
  }

  /// Search across all books for a keyword.
  Future<List<SearchResult>> searchAll(
      List<BibleBook> books, String query) async {
    final results = <SearchResult>[];
    for (final book in books) {
      final bookResults = await searchBook(book, query);
      results.addAll(bookResults);
      // Cap at 50 results for performance
      if (results.length >= 50) break;
    }
    return results;
  }
}

class SearchResult {
  final BibleBook book;
  final int chapter;
  final BibleVerse verse;

  const SearchResult({
    required this.book,
    required this.chapter,
    required this.verse,
  });

  String get reference => '${book.name} $chapter:${verse.number}';
}
