import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/bible_books_data.dart';
import '../../models/bible_models.dart';
import '../../providers/bible_provider.dart';
import 'bible_chapters_screen.dart';

/// Grid of all 66 books split into Old and New Testament
class BibleBooksScreen extends ConsumerWidget {
  const BibleBooksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SectionHeader(
            title: 'Old Testament (${oldTestamentBooks.length} books)'),
        const SizedBox(height: 8),
        _BooksGrid(books: oldTestamentBooks),
        const SizedBox(height: 20),
        _SectionHeader(
            title: 'New Testament (${newTestamentBooks.length} books)'),
        const SizedBox(height: 8),
        _BooksGrid(books: newTestamentBooks),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.secondary,
          ),
    );
  }
}

class _BooksGrid extends ConsumerWidget {
  final List<BibleBook> books;
  const _BooksGrid({required this.books});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 2.4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            ref.read(selectedBookProvider.notifier).state = book;
            ref.read(selectedChapterNumberProvider.notifier).state = null;
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BibleChaptersScreen(book: book),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.tertiary.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              book.name,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall
                  ?.copyWith(fontWeight: FontWeight.w600),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      },
    );
  }
}
