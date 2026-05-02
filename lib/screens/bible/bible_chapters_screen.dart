import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/bible_models.dart';
import '../../providers/bible_provider.dart';
import 'bible_reader_screen.dart';

/// Chapter number grid for a selected book — no async, chapter count is known.
class BibleChaptersScreen extends ConsumerWidget {
  final BibleBook book;

  const BibleChaptersScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
        title: Text(book.name),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(20),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '${book.chapterCount} chapter${book.chapterCount == 1 ? '' : 's'}',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.secondary),
            ),
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          childAspectRatio: 1,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: book.chapterCount,
        itemBuilder: (context, index) {
          final chapterNum = index + 1;
          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              ref.read(selectedChapterNumberProvider.notifier).state =
                  chapterNum;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BibleReaderScreen(
                    book: book,
                    chapterNumber: chapterNum,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.tertiary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                '$chapterNum',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}
