import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../models/mood_entry.dart';
import '../../providers/mood_provider.dart';

class MoodScreen extends ConsumerStatefulWidget {
  const MoodScreen({super.key});

  @override
  ConsumerState<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends ConsumerState<MoodScreen> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final todaysMood = ref.watch(todaysMoodProvider);
    final moods = ref.watch(moodProvider);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mood Tracker', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(
              'How are you feeling right now?',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),

            // Mood selector
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    if (todaysMood != null) ...[
                      Text(
                        'Today you\'re feeling ${todaysMood.mood.label} ${todaysMood.mood.emoji}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap below to update',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 16),
                    ],
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: MoodType.values.map((mood) {
                        final isSelected = todaysMood?.mood == mood;
                        return GestureDetector(
                          onTap: () => _selectMood(mood),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? theme.colorScheme.primary.withValues(alpha: 0.15)
                                  : theme.colorScheme.tertiary.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(16),
                              border: isSelected
                                  ? Border.all(
                                      color: theme.colorScheme.primary,
                                      width: 2,
                                    )
                                  : null,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  mood.emoji,
                                  style: const TextStyle(fontSize: 32),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  mood.label,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Mood chart
            if (moods.length >= 2) ...[
              Text(
                'Your Mood Trends',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildMoodChart(context, moods),
              const SizedBox(height: 24),
              _buildMoodDistribution(context, moods),
            ],

            // Mood history
            if (moods.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text(
                'Recent Entries',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...moods.take(10).map((entry) => _buildMoodHistoryItem(context, entry)),
            ],
          ],
        ),
      ),
    );
  }

  void _selectMood(MoodType mood) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Feeling ${mood.label} ${mood.emoji}'),
        content: TextField(
          controller: _noteController,
          decoration: const InputDecoration(
            hintText: 'Add a note (optional)',
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _noteController.clear();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(moodProvider.notifier).addMood(
                    mood,
                    note: _noteController.text.isEmpty
                        ? null
                        : _noteController.text,
                  );
              Navigator.pop(context);
              _noteController.clear();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodChart(BuildContext context, List<MoodEntry> moods) {
    final theme = Theme.of(context);
    final recentMoods = moods.take(7).toList().reversed.toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    getTitlesWidget: (value, meta) {
                      final moods = ['😠', '😢', '😰', '😴', '😌', '😊'];
                      final index = value.toInt();
                      if (index >= 0 && index < moods.length) {
                        return Text(moods[index],
                            style: const TextStyle(fontSize: 14));
                      }
                      return const Text('');
                    },
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index >= 0 && index < recentMoods.length) {
                        return Text(
                          DateFormat('E').format(recentMoods[index].timestamp),
                          style: theme.textTheme.bodySmall,
                        );
                      }
                      return const Text('');
                    },
                  ),
                ),
                topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              minY: 0,
              maxY: 5,
              lineBarsData: [
                LineChartBarData(
                  spots: recentMoods.asMap().entries.map((entry) {
                    return FlSpot(
                      entry.key.toDouble(),
                      _moodToValue(entry.value.mood),
                    );
                  }).toList(),
                  isCurved: true,
                  color: theme.colorScheme.primary,
                  barWidth: 3,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 5,
                        color: theme.colorScheme.primary,
                        strokeWidth: 2,
                        strokeColor: Colors.white,
                      );
                    },
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _moodToValue(MoodType mood) {
    switch (mood) {
      case MoodType.angry:
        return 0;
      case MoodType.sad:
        return 1;
      case MoodType.anxious:
        return 2;
      case MoodType.tired:
        return 3;
      case MoodType.calm:
        return 4;
      case MoodType.happy:
        return 5;
    }
  }

  Widget _buildMoodDistribution(
      BuildContext context, List<MoodEntry> moods) {
    final theme = Theme.of(context);
    final distribution =
        ref.read(moodProvider.notifier).getMoodDistribution(moods);
    final total = moods.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mood Distribution',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...distribution.entries.map((entry) {
              final percentage = (entry.value / total * 100).toInt();
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Text(entry.key.emoji, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 60,
                      child: Text(entry.key.label,
                          style: theme.textTheme.bodySmall),
                    ),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: entry.value / total,
                        backgroundColor:
                            theme.colorScheme.tertiary.withValues(alpha: 0.3),
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('$percentage%', style: theme.textTheme.bodySmall),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodHistoryItem(BuildContext context, MoodEntry entry) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Text(entry.mood.emoji, style: const TextStyle(fontSize: 28)),
        title: Text(
          entry.mood.label,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          DateFormat('EEEE, MMM d • h:mm a').format(entry.timestamp),
          style: theme.textTheme.bodySmall,
        ),
        trailing: entry.note != null
            ? Icon(Icons.note, color: theme.colorScheme.secondary, size: 20)
            : null,
      ),
    );
  }
}
