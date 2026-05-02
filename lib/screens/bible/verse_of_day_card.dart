import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../models/bible_models.dart';
import '../../providers/bible_provider.dart';

/// Full "Verse of the Day" tab
class VerseOfDayTab extends ConsumerWidget {
  const VerseOfDayTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verseAsync = ref.watch(verseOfTheDayProvider);
    final todayRef = getTodaysVerseRef();
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('EEEE, MMMM d').format(DateTime.now()),
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.secondary),
          ),
          const SizedBox(height: 4),
          Text(
            'Verse of the Day',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          verseAsync.when(
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(40),
                child: CircularProgressIndicator(),
              ),
            ),
            error: (e, st) => _ErrorCard(
              message: 'Could not load verse: $e',
              onRetry: () => ref.invalidate(verseOfTheDayProvider),
            ),
            data: (result) {
              if (result == null) {
                return _ErrorCard(
                  message: 'Verse not found.',
                  onRetry: () => ref.invalidate(verseOfTheDayProvider),
                );
              }
              return _VerseCard(
                  text: result.verse.text, reference: result.displayRef);
            },
          ),

          const SizedBox(height: 24),

          // Encouragement
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.favorite,
                          color: theme.colorScheme.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Today\'s Encouragement',
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _getEncouragement(todayRef.displayRef),
                    style:
                        theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getEncouragement(String ref) {
    const map = {
      'Philippians 4:6':
          'Anxiety is real, but so is God\'s peace. When worry rises, bring it to prayer. You don\'t have to carry it alone.',
      'Philippians 4:7':
          'The peace that surpasses understanding is available to you right now. Let it guard your heart.',
      'Philippians 4:13':
          'Whatever you\'re facing today — you have strength beyond your own. You are not limited to what you can do alone.',
      'Psalm 23:1':
          'You are cared for. You are provided for. You are not wandering alone.',
      'Psalm 46:1':
          'In every storm, God is your refuge. You can run to Him at any moment.',
      'Psalm 34:18':
          'If your heart is broken today, know that you are not invisible. God is close to you right now.',
      'Isaiah 41:10':
          'Fear does not have the final word. You are held by hands stronger than any fear.',
      'Isaiah 40:31':
          'When you are exhausted, there is a source of renewal available to you. Wait on the Lord.',
      'Matthew 11:28':
          'You don\'t have to keep carrying the weight alone. There is rest available for your soul.',
      'Matthew 11:29':
          'His yoke is easy and His burden is light. You were never meant to carry everything yourself.',
      'John 14:27':
          'The peace Jesus gives is different from what the world offers. It is deep, lasting, and real.',
      'John 16:33':
          'Trouble is real, but so is the One who has overcome it. Take heart today.',
      'Romans 8:28':
          'Even the painful chapters of your story are being woven into something good.',
      'Romans 8:38':
          'Nothing — not your worst day, not your deepest fear — can separate you from love.',
      '2 Corinthians 12:9':
          'Your weakness is not a disqualifier. It is the very place where grace shows up most powerfully.',
      'Galatians 6:9':
          'Don\'t give up. The harvest is coming. Keep going, even when you\'re tired.',
      'Ephesians 6:10':
          'You are stronger than you feel right now. Draw on a strength that is not your own.',
      '1 Peter 5:7':
          'Every anxiety you carry — you can hand it over. He cares about what worries you.',
      'Proverbs 3:5':
          'You don\'t have to figure everything out. Trust the One who sees the whole picture.',
      'Proverbs 3:6':
          'When you acknowledge Him in your path, He will make it straight. You are not navigating alone.',
      'Jeremiah 29:11':
          'Your future is not defined by your hardest season. There is a plan, and it is good.',
      'Psalm 121:1':
          'Look up. Your help comes from a source that never sleeps, never tires, never fails.',
      'Psalm 121:2':
          'The One who made heaven and earth is the same One watching over you today.',
      'Hebrews 13:5':
          'You are never truly alone. The promise is clear: I will never leave you.',
      'James 1:2':
          'Trials are not the end of your story. They are the making of your character.',
      'James 1:3':
          'The testing of your faith is producing something in you that cannot be built any other way.',
      'Revelation 21:4':
          'Every tear you\'ve cried has been seen. One day, they will all be wiped away.',
      'Psalm 55:22':
          'Cast your burden. He will sustain you. You will not be shaken.',
      'Nahum 1:7':
          'God is good — not just in general, but to you, specifically, in your trouble.',
      'Zephaniah 3:17':
          'You are not just tolerated. You are delighted in. He rejoices over you with singing.',
    };
    return map[ref] ??
        'Take a moment to sit with this verse. Let it speak to where you are today.';
  }
}

class _VerseCard extends StatelessWidget {
  final String text;
  final String reference;

  const _VerseCard({required this.text, required this.reference});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '"',
              style: TextStyle(
                fontSize: 64,
                height: 0.5,
                color: theme.colorScheme.primary.withValues(alpha: 0.3),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              text,
              style: theme.textTheme.bodyLarge
                  ?.copyWith(height: 1.8, fontSize: 18),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color:
                        theme.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    reference,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.copy, size: 20),
                  tooltip: 'Copy verse',
                  onPressed: () {
                    Clipboard.setData(
                        ClipboardData(text: '"$text" — $reference'));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Verse copied to clipboard'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorCard({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.error_outline,
                size: 48,
                color: theme.colorScheme.error.withValues(alpha: 0.5)),
            const SizedBox(height: 12),
            Text(message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact card for the Home screen
class VerseOfDayHomeCard extends ConsumerWidget {
  const VerseOfDayHomeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verseAsync = ref.watch(verseOfTheDayProvider);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('✝️', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 8),
                  Text(
                    'Verse of the Day',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              verseAsync.when(
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                error: (e, st) => Text(
                  'Could not load verse.',
                  style: theme.textTheme.bodySmall,
                ),
                data: (result) {
                  if (result == null) return const SizedBox.shrink();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '"${result.verse.text}"',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontStyle: FontStyle.italic,
                          height: 1.6,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '— ${result.displayRef}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
