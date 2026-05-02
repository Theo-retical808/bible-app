import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home_screen.dart';
import 'reading/reading_screen.dart';
import 'mood/mood_screen.dart';
import 'journal/journal_screen.dart';
import 'journal/journal_editor_screen.dart';
import 'emergency/emergency_screen.dart';
import 'bible/bible_screen.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _currentIndex = 0;

  // One GlobalKey per tab so each has its own Navigator stack
  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    6,
    (_) => GlobalKey<NavigatorState>(),
  );

  // Tab root widgets
  static const List<Widget> _roots = [
    HomeScreen(),
    ReadingScreen(),
    MoodScreen(),
    JournalScreen(),
    EmergencyScreen(),
    BibleScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final nav = _navigatorKeys[_currentIndex].currentState;
        if (nav != null && nav.canPop()) {
          nav.pop();
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: List.generate(6, (i) {
            return Navigator(
              key: _navigatorKeys[i],
              onGenerateRoute: (settings) => MaterialPageRoute(
                builder: (_) => _roots[i],
                settings: settings,
              ),
            );
          }),
        ),
        // FAB only visible on the Journal tab
        floatingActionButton: _currentIndex == 3
            ? FloatingActionButton(
                onPressed: () {
                  _navigatorKeys[3].currentState?.push(
                    MaterialPageRoute(
                      builder: (_) => const JournalEditorScreen(),
                    ),
                  );
                },
                tooltip: 'New Journal Entry',
                child: const Icon(Icons.add),
              )
            : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            if (index == _currentIndex) {
              // Tap same tab → pop to root
              _navigatorKeys[index].currentState?.popUntil(
                (route) => route.isFirst,
              );
            } else {
              setState(() => _currentIndex = index);
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_stories_outlined),
              selectedIcon: Icon(Icons.auto_stories),
              label: 'Read',
            ),
            NavigationDestination(
              icon: Icon(Icons.mood_outlined),
              selectedIcon: Icon(Icons.mood),
              label: 'Mood',
            ),
            NavigationDestination(
              icon: Icon(Icons.edit_note_outlined),
              selectedIcon: Icon(Icons.edit_note),
              label: 'Journal',
            ),
            NavigationDestination(
              icon: Icon(Icons.emergency_outlined),
              selectedIcon: Icon(Icons.emergency),
              label: 'Help',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Bible',
            ),
          ],
        ),
      ),
    );
  }
}
