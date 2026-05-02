import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/article.dart';
import '../../providers/articles_provider.dart';
import '../../data/sample_articles.dart';
import 'article_detail_screen.dart';

class ReadingScreen extends ConsumerStatefulWidget {
  const ReadingScreen({super.key});

  @override
  ConsumerState<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends ConsumerState<ReadingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _showSearch = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Reading',
                  style: theme.textTheme.headlineMedium,
                ),
                IconButton(
                  icon: Icon(_showSearch ? Icons.close : Icons.search),
                  onPressed: () {
                    setState(() => _showSearch = !_showSearch);
                    if (!_showSearch) {
                      ref.read(searchQueryProvider.notifier).state = '';
                    }
                  },
                ),
              ],
            ),
          ),

          // Search bar
          if (_showSearch)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search articles...',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) {
                  ref.read(searchQueryProvider.notifier).state = value;
                },
              ),
            ),

          // Category chips
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: articleCategories.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    final isSelected =
                        ref.watch(selectedCategoryProvider) == null;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: FilterChip(
                        label: const Text('All'),
                        selected: isSelected,
                        onSelected: (_) {
                          ref.read(selectedCategoryProvider.notifier).state =
                              null;
                        },
                      ),
                    );
                  }
                  final category = articleCategories[index - 1];
                  final isSelected =
                      ref.watch(selectedCategoryProvider) == category;
                  final emoji = categoryIcons[category] ?? '📖';
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: FilterChip(
                      label: Text('$emoji $category'),
                      selected: isSelected,
                      onSelected: (_) {
                        ref.read(selectedCategoryProvider.notifier).state =
                            isSelected ? null : category;
                      },
                    ),
                  );
                },
              ),
            ),
          ),

          // Tabs
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'All Articles'),
              Tab(text: 'Bookmarked'),
              Tab(text: 'In Progress'),
            ],
          ),

          // Article lists
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _ArticleList(
                  articlesProvider: searchedArticlesProvider,
                ),
                _ArticleList(
                  articlesProvider: bookmarkedArticlesProvider,
                  emptyMessage: 'No bookmarked articles yet.\nTap the bookmark icon on any article to save it.',
                ),
                _InProgressList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ArticleList extends ConsumerWidget {
  final ProviderBase<List<Article>> articlesProvider;
  final String emptyMessage;

  const _ArticleList({
    required this.articlesProvider,
    this.emptyMessage = 'No articles found.',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articles = ref.watch(articlesProvider);
    final theme = Theme.of(context);

    if (articles.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Text(
            emptyMessage,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final article = articles[index];
        return _ArticleCard(article: article);
      },
    );
  }
}

class _InProgressList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articles = ref.watch(articlesProvider);
    final inProgress =
        articles.where((a) => a.readProgress > 0 && a.readProgress < 1.0).toList();
    final theme = Theme.of(context);

    if (inProgress.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Text(
            'No articles in progress.\nStart reading to track your progress!',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: inProgress.length,
      itemBuilder: (context, index) {
        final article = inProgress[index];
        return _ArticleCard(article: article, showProgress: true);
      },
    );
  }
}

class _ArticleCard extends ConsumerWidget {
  final Article article;
  final bool showProgress;

  const _ArticleCard({required this.article, this.showProgress = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final emoji = categoryIcons[article.category] ?? '📖';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ArticleDetailScreen(article: article),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.tertiary.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$emoji ${article.category}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${article.readTimeMinutes} min read',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => ref
                        .read(articlesProvider.notifier)
                        .toggleBookmark(article.id),
                    child: Icon(
                      article.isBookmarked
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      color: article.isBookmarked
                          ? theme.colorScheme.primary
                          : null,
                      size: 22,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                article.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                article.summary,
                style: theme.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (showProgress) ...[
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: article.readProgress,
                  backgroundColor: theme.colorScheme.tertiary.withValues(alpha: 0.3),
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 4),
                Text(
                  '${(article.readProgress * 100).toInt()}% complete',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
