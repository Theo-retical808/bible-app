import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/article.dart';
import '../../providers/articles_provider.dart';
import '../../providers/theme_provider.dart';

class ArticleDetailScreen extends ConsumerStatefulWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  ConsumerState<ArticleDetailScreen> createState() =>
      _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends ConsumerState<ArticleDetailScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (maxScroll > 0) {
      final progress = (currentScroll / maxScroll).clamp(0.0, 1.0);
      ref
          .read(articlesProvider.notifier)
          .updateReadProgress(widget.article.id, progress);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fontSize = ref.watch(fontSizeProvider);
    final articles = ref.watch(articlesProvider);
    final article =
        articles.firstWhere((a) => a.id == widget.article.id);

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
        title: Text(article.category),
        actions: [
          IconButton(
            icon: Icon(
              article.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            ),
            onPressed: () => ref
                .read(articlesProvider.notifier)
                .toggleBookmark(article.id),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: article.readProgress,
            backgroundColor: theme.colorScheme.tertiary.withValues(alpha: 0.3),
            color: theme.colorScheme.primary,
            minHeight: 3,
          ),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: fontSize + 6,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.person_outline,
                    size: 16, color: theme.colorScheme.secondary),
                const SizedBox(width: 4),
                Text(
                  article.author,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                Icon(Icons.timer_outlined,
                    size: 16, color: theme.colorScheme.secondary),
                const SizedBox(width: 4),
                Text(
                  '${article.readTimeMinutes} min read',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const Divider(height: 32),
            // Render content with basic markdown-like formatting
            _buildContent(context, article.content, fontSize),
            const SizedBox(height: 40),
            Center(
              child: Column(
                children: [
                  Icon(Icons.check_circle_outline,
                      color: theme.colorScheme.primary, size: 40),
                  const SizedBox(height: 8),
                  Text(
                    'End of article',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      // Font size controls
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: theme.cardTheme.color ?? theme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Aa', style: TextStyle(fontSize: 12)),
            Expanded(
              child: Slider(
                value: fontSize,
                min: 12,
                max: 24,
                divisions: 6,
                label: '${fontSize.toInt()}',
                onChanged: (value) {
                  ref.read(fontSizeProvider.notifier).setFontSize(value);
                },
              ),
            ),
            const Text('Aa', style: TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, String content, double fontSize) {
    final theme = Theme.of(context);
    final paragraphs = content.split('\n\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paragraphs.map((paragraph) {
        final trimmed = paragraph.trim();
        if (trimmed.isEmpty) return const SizedBox(height: 8);

        // Bold headers
        if (trimmed.startsWith('**') && trimmed.endsWith('**')) {
          return Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              trimmed.replaceAll('**', ''),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: fontSize + 2,
              ),
            ),
          );
        }

        // Bullet points
        if (trimmed.startsWith('•') || trimmed.startsWith('- ')) {
          final lines = trimmed.split('\n');
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: lines.map((line) {
                return Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 4),
                  child: Text(
                    line,
                    style: TextStyle(fontSize: fontSize, height: 1.6),
                  ),
                );
              }).toList(),
            ),
          );
        }

        // Numbered items
        if (RegExp(r'^\d+\.').hasMatch(trimmed)) {
          final lines = trimmed.split('\n');
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: lines.map((line) {
                return Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 4),
                  child: _buildRichText(line, fontSize, theme),
                );
              }).toList(),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: _buildRichText(trimmed, fontSize, theme),
        );
      }).toList(),
    );
  }

  Widget _buildRichText(String text, double fontSize, ThemeData theme) {
    // Simple bold text handling
    final parts = text.split('**');
    if (parts.length <= 1) {
      return Text(text, style: TextStyle(fontSize: fontSize, height: 1.6));
    }

    final spans = <TextSpan>[];
    for (int i = 0; i < parts.length; i++) {
      spans.add(TextSpan(
        text: parts[i],
        style: TextStyle(
          fontSize: fontSize,
          height: 1.6,
          fontWeight: i.isOdd ? FontWeight.bold : FontWeight.normal,
        ),
      ));
    }

    return RichText(text: TextSpan(style: TextStyle(color: theme.colorScheme.onSurface), children: spans));
  }
}
