import 'package:flutter/material.dart';

import '../contents/dummy_data.dart';
import '../models/chat.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar.dart';
import 'call_screen.dart';

/// Calls tab: favourites, call-link row and recent call history.
class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  void _startCall(BuildContext context, String name, int colorValue,
      String initials, bool video) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => CallScreen(
          name: name,
          colorValue: colorValue,
          initials: initials,
          isVideo: video,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Chat> favourites =
        DummyData.chats.where((Chat c) => c.isFavourite && !c.isGroup).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calls',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Search is demo-only')),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (String value) =>
                ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$value (demo)')),
            ),
            itemBuilder: (BuildContext context) =>
                const <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                  value: 'Clear call log', child: Text('Clear call log')),
              PopupMenuItem<String>(
                  value: 'Settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNewCallSheet(context),
        tooltip: 'New call',
        child: const Icon(Icons.add_call),
      ),
      body: ListView(
        children: <Widget>[
          const _Header('Favourites'),
          SizedBox(
            height: 92,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: favourites.length + 1,
              itemBuilder: (BuildContext context, int index) {
                if (index == 0) {
                  return _FavouriteItem(
                    label: 'Add',
                    child: CircleAvatar(
                      radius: 26,
                      backgroundColor: WaColors.searchField(context),
                      child: Icon(
                        Icons.add,
                        color: WaColors.primaryText(context),
                      ),
                    ),
                    onTap: () => _showNewCallSheet(context),
                  );
                }
                final Chat chat = favourites[index - 1];
                return _FavouriteItem(
                  label: chat.name.split(' ').first,
                  child: InitialsAvatar(
                    initials: chat.initials,
                    colorValue: chat.colorValue,
                    radius: 26,
                    isOnline: chat.isOnline,
                  ),
                  onTap: () => _startCall(context, chat.name,
                      chat.colorValue, chat.initials, false),
                );
              },
            ),
          ),
          ListTile(
            leading: const CircleAvatar(
              radius: 22,
              backgroundColor: WaColors.green,
              child: Icon(Icons.link, color: Colors.white),
            ),
            title: const Text(
              'Create call link',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            subtitle: const Text('Share a link for your WhatsApp call'),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Call links are demo-only in this clone'),
              ),
            ),
          ),
          const _Header('Recent'),
          ...DummyData.calls.map(
            (CallEntry call) => _CallTile(
              call: call,
              onTap: () => _startCall(
                context,
                call.name,
                call.colorValue,
                call.initials,
                call.kind == CallKind.video,
              ),
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  void _showNewCallSheet(BuildContext context) {
    final BuildContext pageContext = context;
    final List<Chat> contacts =
        DummyData.chats.where((Chat c) => !c.isGroup).toList();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: WaColors.scaffold(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext sheetContext) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          maxChildSize: 0.92,
          builder: (BuildContext context, ScrollController controller) {
            return Column(
              children: <Widget>[
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 18, 20, 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'New call',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: controller,
                    itemCount: contacts.length,
                    itemBuilder: (BuildContext context, int index) {
                      final Chat chat = contacts[index];
                      return ListTile(
                        leading: InitialsAvatar(
                          initials: chat.initials,
                          colorValue: chat.colorValue,
                          radius: 22,
                          isOnline: chat.isOnline,
                        ),
                        title: Text(chat.name),
                        subtitle: Text(chat.about),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            IconButton(
                              icon: const Icon(Icons.call,
                                  color: WaColors.teal),
                              onPressed: () {
                                Navigator.of(sheetContext).pop();
                                _startCall(pageContext, chat.name,
                                    chat.colorValue, chat.initials, false);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.videocam,
                                  color: WaColors.teal),
                              onPressed: () {
                                Navigator.of(sheetContext).pop();
                                _startCall(pageContext, chat.name,
                                    chat.colorValue, chat.initials, true);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        label,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _FavouriteItem extends StatelessWidget {
  const _FavouriteItem({
    required this.label,
    required this.child,
    required this.onTap,
  });

  final String label;
  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 72,
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: <Widget>[
            child,
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

class _CallTile extends StatelessWidget {
  const _CallTile({required this.call, required this.onTap});

  final CallEntry call;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool missed = call.direction == CallDirection.missed;
    final IconData directionIcon;
    final Color directionColor;
    switch (call.direction) {
      case CallDirection.incoming:
        directionIcon = Icons.call_received;
        directionColor = WaColors.green;
        break;
      case CallDirection.outgoing:
        directionIcon = Icons.call_made;
        directionColor = WaColors.green;
        break;
      case CallDirection.missed:
        directionIcon = Icons.call_missed;
        directionColor = const Color(0xFFEA0038);
        break;
    }

    return ListTile(
      leading: InitialsAvatar(
        initials: call.initials,
        colorValue: call.colorValue,
        radius: 24,
      ),
      title: Text(
        call.count > 1 ? '${call.name} (${call.count})' : call.name,
        style: TextStyle(
          fontSize: 16.5,
          fontWeight: FontWeight.w600,
          color: missed
              ? const Color(0xFFEA0038)
              : WaColors.primaryText(context),
        ),
      ),
      subtitle: Row(
        children: <Widget>[
          Icon(directionIcon, size: 16, color: directionColor),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              call.duration == null
                  ? call.time
                  : '${call.time} · ${call.duration}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      trailing: Icon(
        call.kind == CallKind.video ? Icons.videocam_outlined : Icons.call_outlined,
        color: WaColors.teal,
        size: 26,
      ),
      onTap: onTap,
    );
  }
}
