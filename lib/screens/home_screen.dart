import 'package:flutter/material.dart';
import 'package:whatsapp/contents/colors.dart';
import 'package:whatsapp/models/chatlistmodel.dart';
import 'package:whatsapp/models/menu_item.dart';
import 'package:whatsapp/models/chat_filter.dart';
import 'package:whatsapp/widgets/widgets.dart';
import 'package:whatsapp/screens/archive_screen.dart';
import 'package:whatsapp/screens/camera_screen.dart';
import 'package:whatsapp/screens/chat_screen.dart';
import 'package:whatsapp/screens/home_screen_parts.dart';
import 'package:whatsapp/screens/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 0;
  int _selectedFilterIndex = 0;
  List<ChatTile> _filteredChats = chatList;
  OverlayEntry? _overlayEntry;
  bool _isMenuOpen = false;

  void _toggleMenu() {
    if (_isMenuOpen) {
      _closeMenu();
    } else {
      _openMenu();
    }
  }

  void _openMenu() {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isMenuOpen = true);
  }

  void _closeMenu() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() => _isMenuOpen = false);
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => PopupMenu(
        onClose: _closeMenu,
        items: menuItems
            .map((item) => MenuItemTile(label: item.label, onTap: _closeMenu))
            .toList(),
      ),
    );
  }

  void _filterChats(int filterIndex) {
    setState(() {
      _selectedFilterIndex = filterIndex;
      _filteredChats = filterChats(filterIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        title: const Text(
          "Whatsapp",
          style: TextStyle(
            color: primaryTxtDark,
            fontSize: 25,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: primaryTxtDark),
            iconSize: 24,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CameraScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: primaryTxtDark),
            iconSize: 24,
            onPressed: _toggleMenu,
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          FloatingActionButton.small(
            heroTag: "metaAiFab",
            backgroundColor: card,
            onPressed: () {},
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                "assets/Meta_AI_Logo_(2026).svg.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "newChatFab",
            elevation: 1,
            backgroundColor: green,
            onPressed: () {},
            child: const Icon(Icons.add_comment_rounded, color: Colors.black),
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(color: card, height: 1, thickness: 0.5),
          NavigationBarTheme(
            data: NavigationBarThemeData(
              indicatorColor: selectedFilterBg,
              backgroundColor: bgcolor,
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const TextStyle(
                    color: primaryTxtDark,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  );
                }
                return const TextStyle(
                  color: secondaryTxtDark,
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                );
              }),
              iconTheme: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const IconThemeData(color: selectedFilterTxt, size: 24);
                }
                return const IconThemeData(color: primaryTxtDark, size: 24);
              }),
            ),
            child: NavigationBar(
              selectedIndex: _currentTab,
              onDestinationSelected: (index) {
                setState(() => _currentTab = index);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.chat_outlined),
                  selectedIcon: Icon(Icons.chat),
                  label: 'Chats',
                ),
                NavigationDestination(
                  icon: Icon(Icons.donut_large_rounded),
                  label: 'Status',
                ),
                NavigationDestination(
                  icon: Icon(Icons.groups_2_outlined),
                  selectedIcon: Icon(Icons.groups_2),
                  label: 'Communities',
                ),
                NavigationDestination(
                  icon: Icon(Icons.call_outlined),
                  selectedIcon: Icon(Icons.call),
                  label: 'Calls',
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15, 8, 15, 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            HomeSearchBar(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  _buildFilterBar(),
                  _buildArchiveTile(),
                  if (_filteredChats.isEmpty)
                    const EmptyState(message: "No chats found")
                  else
                    ..._filteredChats.map(_buildChatTile),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: homeFilters.length + 1,
        itemBuilder: (context, index) {
          if (index == homeFilters.length) {
            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width: 40,
                  decoration: BoxDecoration(
                    color: receivedmessage,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.add, color: secondaryTxtDark),
                ),
              ),
            );
          }
          return FilterChipWidget(
            label: homeFilters[index].label,
            isSelected: _selectedFilterIndex == index,
            onTap: () => _filterChats(index),
          );
        },
      ),
    );
  }

  Widget _buildArchiveTile() {
    return ListTile(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ArchiveScreen()),
      ),
      leading: const Icon(Icons.archive_outlined, color: secondaryTxtDark, size: 24),
      title: const Text(
        "Archived",
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: secondaryTxtDark,
        ),
      ),
    );
  }

  Widget _buildChatTile(ChatTile chat) {
    return ListTile(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ChatScreen(chat: chat)),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: CircularAvatar(child: chat.dpImage),
      title: Text(
        chat.title,
        style: const TextStyle(
          color: primaryTxtDark,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        chat.subtitle,
        style: const TextStyle(color: secondaryTxtDark, fontSize: 14),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            chat.timeDate,
            style: TextStyle(
              color: chat.unreadCount > 0 ? unreadBadge : secondaryTxtDark,
              fontSize: 12,
            ),
          ),
          if (chat.icon != null || chat.unreadCount > 0) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (chat.icon != null)
                  Icon(chat.icon, color: secondaryTxtDark, size: 18),
                if (chat.icon != null && chat.unreadCount > 0)
                  const SizedBox(width: 4),
                if (chat.unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: unreadBadge,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${chat.unreadCount}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
