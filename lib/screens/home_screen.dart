import 'package:flutter/material.dart';

import '../contents/dummy_data.dart';
import 'calls_screen.dart';
import 'chats_screen.dart';
import 'communities_screen.dart';
import 'settings_screen.dart';
import 'status_screen.dart';

/// Bottom-tab shell: Chats, Updates, Communities, Calls, You.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final int unread = DummyData.totalUnread;
    final int missed = DummyData.missedCalls;
    final bool hasNewStatus =
        DummyData.statuses.any((s) => !s.viewed);

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: <Widget>[
          ChatsScreen(onChanged: () => setState(() {})),
          const StatusScreen(),
          const CommunitiesScreen(),
          const CallsScreen(),
          SettingsScreen(
            themeMode: widget.themeMode,
            onThemeModeChanged: widget.onThemeModeChanged,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (int i) => setState(() => _index = i),
        destinations: <NavigationDestination>[
          NavigationDestination(
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text('$unread'),
              child: const Icon(Icons.chat_bubble_outline),
            ),
            selectedIcon: Badge(
              isLabelVisible: unread > 0,
              label: Text('$unread'),
              child: const Icon(Icons.chat_bubble),
            ),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: hasNewStatus,
              child: const Icon(Icons.donut_large_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: hasNewStatus,
              child: const Icon(Icons.donut_large),
            ),
            label: 'Updates',
          ),
          const NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups),
            label: 'Communities',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: missed > 0,
              label: Text('$missed'),
              child: const Icon(Icons.call_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: missed > 0,
              label: Text('$missed'),
              child: const Icon(Icons.call),
            ),
            label: 'Calls',
          ),
          const NavigationDestination(
            icon: CircleAvatar(
              radius: 13,
              backgroundColor: Color(0xFF008069),
              child: Text(
                'A',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
            label: 'You',
          ),
        ],
      ),
    );
  }
}
