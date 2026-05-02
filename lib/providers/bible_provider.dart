import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/bible_models.dart';
import '../data/bible_books_data.dart';
import '../services/bible_local_service.dart';

// ─── Book list ────────────────────────────────────────────────────────────────

final bibleAllBooksProvider = Provider<List<BibleBook>>((ref) => bibleBooks);

// ─── Selected book ────────────────────────────────────────────────────────────

final selectedBookProvider = StateProvider<BibleBook?>((ref) => null);

// ─── Selected chapter number (1-based) ───────────────────────────────────────

final selectedChapterNumberProvider = StateProvider<int?>((ref) => null);

// ─── Chapter content ──────────────────────────────────────────────────────────

// Family provider keyed by (folderName, chapterNumber) — avoids stale state
// when navigating between chapters.
final chapterFamilyProvider = FutureProvider.autoDispose
    .family<BibleChapter?, (String, int)>((ref, key) async {
  final (folderName, chapterNum) = key;
  final book = bibleBooks.firstWhere(
    (b) => b.folderName == folderName,
    orElse: () => bibleBooks.first,
  );
  return BibleLocalService.instance.loadChapter(book, chapterNum);
});

// Legacy single-chapter provider kept for compatibility
final chapterProvider =
    FutureProvider.autoDispose<BibleChapter?>((ref) async {
  final book = ref.watch(selectedBookProvider);
  final chapterNum = ref.watch(selectedChapterNumberProvider);
  if (book == null || chapterNum == null) return null;
  return BibleLocalService.instance.loadChapter(book, chapterNum);
});

// ─── Verse of the Day ─────────────────────────────────────────────────────────

final verseOfTheDayProvider =
    FutureProvider.autoDispose<_VerseOfDayResult?>((ref) async {
  final ref_ = getTodaysVerseRef();
  final book = bibleBooks.firstWhere(
    (b) => b.folderName == ref_.folderName,
    orElse: () => bibleBooks.first,
  );
  final verse =
      await BibleLocalService.instance.loadVerse(book, ref_.chapter, ref_.verse);
  if (verse == null) return null;
  return _VerseOfDayResult(verse: verse, displayRef: ref_.displayRef);
});

class _VerseOfDayResult {
  final BibleVerse verse;
  final String displayRef;
  const _VerseOfDayResult({required this.verse, required this.displayRef});
}

// ─── Search ───────────────────────────────────────────────────────────────────

final bibleSearchQueryProvider = StateProvider<String>((ref) => '');

final bibleSearchResultsProvider =
    FutureProvider.autoDispose<List<SearchResult>>((ref) async {
  final query = ref.watch(bibleSearchQueryProvider).trim();
  if (query.isEmpty) return [];
  return BibleLocalService.instance.searchAll(bibleBooks, query);
});
