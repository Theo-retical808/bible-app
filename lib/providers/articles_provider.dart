import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article.dart';
import '../data/sample_articles.dart';

final articlesProvider =
    StateNotifierProvider<ArticlesNotifier, List<Article>>((ref) {
  return ArticlesNotifier();
});

final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final filteredArticlesProvider = Provider<List<Article>>((ref) {
  final articles = ref.watch(articlesProvider);
  final category = ref.watch(selectedCategoryProvider);
  if (category == null || category.isEmpty) return articles;
  return articles.where((a) => a.category == category).toList();
});

final bookmarkedArticlesProvider = Provider<List<Article>>((ref) {
  final articles = ref.watch(articlesProvider);
  return articles.where((a) => a.isBookmarked).toList();
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchedArticlesProvider = Provider<List<Article>>((ref) {
  final articles = ref.watch(filteredArticlesProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  if (query.isEmpty) return articles;
  return articles
      .where((a) =>
          a.title.toLowerCase().contains(query) ||
          a.summary.toLowerCase().contains(query) ||
          a.category.toLowerCase().contains(query))
      .toList();
});

class ArticlesNotifier extends StateNotifier<List<Article>> {
  ArticlesNotifier() : super(getSampleArticles()) {
    _loadBookmarks();
    _loadProgress();
  }

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarkedIds = prefs.getStringList('bookmarkedArticles') ?? [];
    state = [
      for (final article in state)
        if (bookmarkedIds.contains(article.id))
          article.copyWith(isBookmarked: true)
        else
          article,
    ];
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    state = [
      for (final article in state)
        article.copyWith(
          readProgress: prefs.getDouble('progress_${article.id}') ?? 0.0,
        ),
    ];
  }

  Future<void> toggleBookmark(String articleId) async {
    final prefs = await SharedPreferences.getInstance();
    state = [
      for (final article in state)
        if (article.id == articleId)
          article.copyWith(isBookmarked: !article.isBookmarked)
        else
          article,
    ];
    final bookmarkedIds =
        state.where((a) => a.isBookmarked).map((a) => a.id).toList();
    await prefs.setStringList('bookmarkedArticles', bookmarkedIds);
  }

  Future<void> updateReadProgress(String articleId, double progress) async {
    final prefs = await SharedPreferences.getInstance();
    state = [
      for (final article in state)
        if (article.id == articleId)
          article.copyWith(readProgress: progress)
        else
          article,
    ];
    await prefs.setDouble('progress_$articleId', progress);
  }
}
