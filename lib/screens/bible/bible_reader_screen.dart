import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/bible_models.dart';
import '../../providers/bible_provider.dart';
import '../../providers/theme_provider.dart';

/// Reads a full chapter from local assets and displays all verses.
class BibleReaderScreen extends ConsumerWidget {
  final BibleBook book;
  final int chapterNumber;

  const BibleReaderScreen({
    super.key,
    required this.book,
    required this.chapterNumber,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Use family provider keyed by (folderName, chapter) — always fresh
    final chapterAsync =
        ref.watch(chapterFamilyProvider((book.folderName, chapterNumber)));
    final fontSize = ref.watch(fontSizeProvider);
    final theme = Theme.of(context);

    final hasPrev = chapterNumber > 1;
    final hasNext = chapterNumber < book.chapterCount;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
        title: Text('${book.name} $chapterNumber'),
        actions: [
          PopupMenuButton<double>(
            icon: const Icon(Icons.text_fields),
            tooltip: 'Font size',
            initialValue: fontSize,
            onSelected: (size) =>
                ref.read(fontSizeProvider.notifier).setFontSize(size),
            itemBuilder: (_) => [12, 14, 16, 18, 20, 22, 24]
                .map((s) => PopupMenuItem(
                      value: s.toDouble(),
                      child: Text('$s pt',
                          style: TextStyle(fontSize: s.toDouble())),
                    ))
                .toList(),
          ),
        ],
      ),
      body: chapterAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline,
                    size: 48,
                    color: theme.colorScheme.error.withValues(alpha: 0.5)),
                const SizedBox(height: 12),
                Text('Could not load chapter.\n$e',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () =>
                      ref.invalidate(chapterFamilyProvider((book.folderName, chapterNumber))),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        data: (chapter) {
          if (chapter == null || chapter.verses.isEmpty) {
            return const Center(child: Text('No verses found for this chapter.'));
          }
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  itemCount: chapter.verses.length,
                  itemBuilder: (context, index) {
                    final verse = chapter.verses[index];
                    return _VerseRow(
                      verse: verse,
                      book: book,
                      chapterNumber: chapterNumber,
                      fontSize: fontSize,
                    );
                  },
                ),
              ),

              // Prev / Next navigation bar
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color ?? theme.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: hasPrev
                          ? OutlinedButton.icon(
                              onPressed: () =>
                                  _navigate(context, chapterNumber - 1),
                              icon: const Icon(Icons.chevron_left, size: 18),
                              label: Text('Ch. ${chapterNumber - 1}'),
                            )
                          : const SizedBox.shrink(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: hasNext
                          ? ElevatedButton.icon(
                              onPressed: () =>
                                  _navigate(context, chapterNumber + 1),
                              icon: const Icon(Icons.chevron_right, size: 18),
                              label: Text('Ch. ${chapterNumber + 1}'),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _navigate(BuildContext context, int newChapter) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          book: book,
          chapterNumber: newChapter,
        ),
      ),
    );
  }
}

class _VerseRow extends StatefulWidget {
  final BibleVerse verse;
  final BibleBook book;
  final int chapterNumber;
  final double fontSize;

  const _VerseRow({
    required this.verse,
    required this.book,
    required this.chapterNumber,
    required this.fontSize,
  });

  @override
  State<_VerseRow> createState() => _VerseRowState();
}

class _VerseRowState extends State<_VerseRow> {
  bool _highlighted = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final verseRef =
        '${widget.book.name} ${widget.chapterNumber}:${widget.verse.number}';

    return GestureDetector(
      onTap: () => setState(() => _highlighted = !_highlighted),
      onLongPress: () {
        Clipboard.setData(
            ClipboardData(text: '"${widget.verse.text}" — $verseRef'));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Verse copied to clipboard'),
            duration: Duration(seconds: 2),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        decoration: BoxDecoration(
          color: _highlighted
              ? theme.colorScheme.primary.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 28,
              child: Text(
                '${widget.verse.number}',
                style: TextStyle(
                  fontSize: widget.fontSize - 2,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                  height: 1.7,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                widget.verse.text,
                style: TextStyle(
                  fontSize: widget.fontSize,
                  height: 1.7,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
