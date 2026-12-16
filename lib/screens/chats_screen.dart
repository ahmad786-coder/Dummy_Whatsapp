import 'package:flutter/material.dart';

import '../contents/dummy_data.dart';
import '../models/chat.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar.dart';
import 'chat_screen.dart';

enum _ChatFilter { all, unread, favourites, groups }

/// Chat list: search, filter chips, archived row, pinned chats,
/// unread badges, online dots, long-press actions and new-chat sheet.
class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key, this.onChanged});

  /// Called after unread counts / ordering change so the shell badge updates.
  final VoidCallback? onChanged;

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  _ChatFilter _filter = _ChatFilter.all;
  bool _showArchived = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Chat> get _visibleChats {
    List<Chat> list = DummyData.chats
        .where((Chat c) => _showArchived ? c.isArchived : !c.isArchived)
        .toList();
    switch (_filter) {
      case _ChatFilter.unread:
        list = list.where((Chat c) => c.unreadCount > 0).toList();
        break;
      case _ChatFilter.favourites:
        list = list.where((Chat c) => c.isFavourite).toList();
        break;
      case _ChatFilter.groups:
        list = list.where((Chat c) => c.isGroup).toList();
        break;
      case _ChatFilter.all:
        break;
    }
    if (_query.isNotEmpty) {
      final String q = _query.toLowerCase();
      list = list
          .where((Chat c) =>
              c.name.toLowerCase().contains(q) ||
              c.lastMessage.toLowerCase().contains(q))
          .toList();
    }
    // Pinned chats first, original order otherwise.
    list.sort((Chat a, Chat b) {
      if (a.isPinned == b.isPinned) return 0;
      return a.isPinned ? -1 : 1;
    });
    return list;
  }

  Future<void> _openChat(Chat chat) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => ChatScreen(chat: chat),
      ),
    );
    if (mounted) setState(() {});
    widget.onChanged?.call();
  }

  void _showChatActions(Chat chat) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: WaColors.scaffold(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext sheetContext) {
        Widget tile(IconData icon, String label, VoidCallback action) {
          return ListTile(
            leading: Icon(icon),
            title: Text(label),
            onTap: () {
              Navigator.of(sheetContext).pop();
              setState(action);
              widget.onChanged?.call();
            },
          );
        }

        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: InitialsAvatar(
                  initials: chat.initials,
                  colorValue: chat.colorValue,
                  radius: 20,
                  isGroup: chat.isGroup,
                ),
                title: Text(
                  chat.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const Divider(),
              tile(
                chat.isPinned ? Icons.push_pin_outlined : Icons.push_pin,
                chat.isPinned ? 'Unpin chat' : 'Pin chat',
                () => chat.isPinned = !chat.isPinned,
              ),
              tile(
                chat.isMuted
                    ? Icons.notifications_outlined
                    : Icons.notifications_off_outlined,
                chat.isMuted ? 'Unmute notifications' : 'Mute notifications',
                () => chat.isMuted = !chat.isMuted,
              ),
              tile(
                chat.isArchived ? Icons.unarchive_outlined : Icons.archive_outlined,
                chat.isArchived ? 'Unarchive chat' : 'Archive chat',
                () => chat.isArchived = !chat.isArchived,
              ),
              tile(
                Icons.mark_chat_read_outlined,
                'Mark as read',
                () => chat.unreadCount = 0,
              ),
              tile(
                chat.isFavourite ? Icons.favorite : Icons.favorite_border,
                chat.isFavourite
                    ? 'Remove from favourites'
                    : 'Add to favourites',
                () => chat.isFavourite = !chat.isFavourite,
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  void _showNewChatSheet() {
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
          initialChildSize: 0.75,
          maxChildSize: 0.92,
          builder: (BuildContext context, ScrollController controller) {
            return Column(
              children: <Widget>[
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 18, 20, 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'New chat',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: WaColors.green,
                    child: Icon(Icons.group, color: Colors.white),
                  ),
                  title: const Text('New group'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      const SnackBar(
                          content: Text('Group creation is demo-only')),
                    );
                  },
                ),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: WaColors.green,
                    child: Icon(Icons.person_add, color: Colors.white),
                  ),
                  title: const Text('New contact'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      const SnackBar(
                          content: Text('Contacts are demo-only')),
                    );
                  },
                ),
                const Divider(),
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
                        onTap: () {
                          Navigator.of(sheetContext).pop();
                          _openChat(chat);
                        },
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

  @override
  Widget build(BuildContext context) {
    final List<Chat> chats = _visibleChats;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _showArchived ? 'Archived' : 'WhatsApp',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w700,
            color: _showArchived
                ? WaColors.primaryText(context)
                : WaColors.green,
          ),
        ),
        leading: _showArchived
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => setState(() => _showArchived = false),
              )
            : null,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            tooltip: 'Camera',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Camera is demo-only')),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (String value) {
              if (value == 'archived') {
                setState(() => _showArchived = true);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$value (demo)')),
                );
              }
            },
            itemBuilder: (BuildContext context) =>
                const <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                  value: 'New group', child: Text('New group')),
              PopupMenuItem<String>(
                  value: 'New broadcast', child: Text('New broadcast')),
              PopupMenuItem<String>(
                  value: 'Linked devices', child: Text('Linked devices')),
              PopupMenuItem<String>(value: 'archived', child: Text('Archived')),
              PopupMenuItem<String>(
                  value: 'Settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showNewChatSheet,
        tooltip: 'New chat',
        child: const Icon(Icons.chat),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (String value) =>
                  setState(() => _query = value.trim()),
              decoration: InputDecoration(
                hintText: 'Ask Meta AI or Search',
                hintStyle:
                    TextStyle(color: WaColors.secondaryText(context)),
                prefixIcon: Icon(
                  Icons.search,
                  color: WaColors.secondaryText(context),
                ),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
                filled: true,
                fillColor: WaColors.searchField(context),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(26),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          if (!_showArchived) _buildFilterChips(context),
          Expanded(
            child: chats.isEmpty
                ? _EmptyState(query: _query)
                : ListView.builder(
                    itemCount: chats.length + (_showArchived ? 0 : 1),
                    itemBuilder: (BuildContext context, int index) {
                      if (!_showArchived && index == 0) {
                        return _ArchivedRow(
                          count: DummyData.archivedCount,
                          onTap: () => setState(() => _showArchived = true),
                        );
                      }
                      final Chat chat =
                          chats[_showArchived ? index : index - 1];
                      return _ChatTile(
                        chat: chat,
                        onTap: () => _openChat(chat),
                        onLongPress: () => _showChatActions(chat),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    final List<(_ChatFilter, String)> chips = <(_ChatFilter, String)>[
      (_ChatFilter.all, 'All'),
      (_ChatFilter.unread, 'Unread'),
      (_ChatFilter.favourites, 'Favourites'),
      (_ChatFilter.groups, 'Groups'),
    ];
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        children: chips.map(((_ChatFilter, String) chip) {
          final bool selected = _filter == chip.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(chip.$2),
              selected: selected,
              showCheckmark: false,
              backgroundColor: WaColors.chipUnselected(context),
              selectedColor: WaColors.chipSelected(context),
              side: BorderSide.none,
              labelStyle: TextStyle(
                color: selected && WaColors.isDark(context)
                    ? Colors.white
                    : WaColors.primaryText(context),
                fontWeight: FontWeight.w500,
              ),
              onSelected: (_) => setState(() => _filter = chip.$1),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ArchivedRow extends StatelessWidget {
  const _ArchivedRow({required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const SizedBox(
        width: 52,
        child: Icon(Icons.archive_outlined, size: 24),
      ),
      title: const Text(
        'Archived',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      trailing: count > 0
          ? Text(
              '$count',
              style: const TextStyle(
                color: WaColors.green,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
      onTap: onTap,
    );
  }
}

class _ChatTile extends StatelessWidget {
  const _ChatTile({
    required this.chat,
    required this.onTap,
    required this.onLongPress,
  });

  final Chat chat;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final bool hasUnread = chat.unreadCount > 0;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      leading: InitialsAvatar(
        initials: chat.initials,
        colorValue: chat.colorValue,
        radius: 26,
        isOnline: chat.isOnline,
        isGroup: chat.isGroup,
      ),
      title: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              chat.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            chat.lastTime,
            style: TextStyle(
              fontSize: 12,
              color: hasUnread
                  ? WaColors.green
                  : WaColors.secondaryText(context),
              fontWeight: hasUnread ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
      subtitle: Row(
        children: <Widget>[
          if (chat.lastMessageStatus != null && !chat.isTyping) ...<Widget>[
            MessageTicks(status: chat.lastMessageStatus!, size: 16),
            const SizedBox(width: 4),
          ],
          Expanded(
            child: Text(
              chat.isTyping ? 'typing...' : chat.lastMessage,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: chat.isTyping
                    ? WaColors.green
                    : WaColors.secondaryText(context),
                fontStyle:
                    chat.isTyping ? FontStyle.italic : FontStyle.normal,
                fontWeight: hasUnread ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          if (chat.isMuted)
            Icon(
              Icons.volume_off,
              size: 16,
              color: WaColors.secondaryText(context),
            ),
          if (chat.isPinned) ...<Widget>[
            const SizedBox(width: 4),
            Icon(
              Icons.push_pin,
              size: 15,
              color: WaColors.secondaryText(context),
            ),
          ],
          if (hasUnread) ...<Widget>[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              constraints: const BoxConstraints(minWidth: 20),
              decoration: BoxDecoration(
                color: WaColors.badgeGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${chat.unreadCount}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
      onTap: onTap,
      onLongPress: onLongPress,
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.search_off,
              size: 56,
              color: WaColors.secondaryText(context),
            ),
            const SizedBox(height: 14),
            Text(
              query.isEmpty
                  ? 'No chats here yet'
                  : 'No results for "$query"',
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
