import 'package:flutter/material.dart';
import 'package:whatsapp/contents/colors.dart';
import 'package:whatsapp/models/chatlistmodel.dart';
import 'package:whatsapp/models/chat_filter.dart';
import 'package:whatsapp/widgets/widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const _emptyStyle = TextStyle(color: secondaryTxtDark, fontSize: 16);
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  int _selectedFilterIndex = 0;
  final List<ChatTile> _recentSearches = List.from(chatList);

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<ChatTile> _getSearchResults(String query) {
    if (query.isEmpty) return [];
    final lower = query.toLowerCase();
    return chatList
        .where((c) =>
            c.title.toLowerCase().contains(lower) ||
            c.subtitle.toLowerCase().contains(lower))
        .toList();
  }

  void _clearRecentSearches() {
    setState(() => _recentSearches.clear());
  }

  Widget _buildRecentSearch(ChatTile chat) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: SizedBox(
        width: 65,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularAvatar(size: 50, child: chat.dpImage),
            const SizedBox(height: 6),
            Text(
              chat.title,
              style: const TextStyle(
                color: primaryTxtDark,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResultTile(ChatTile chat) {
    return ListTile(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _controller.text;
    final results = _getSearchResults(query);

    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        titleSpacing: 0,
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            cursorColor: hintTxtDark,
            style: const TextStyle(color: primaryTxtDark, fontSize: 17),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              filled: true,
              fillColor: card,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(30),
              ),
              hintText: "Search...",
              prefixIcon: IconButton(
                icon: const Icon(Icons.arrow_back, color: secondaryTxtDark, size: 24),
                onPressed: () => Navigator.pop(context),
              ),
              suffixIcon: query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: secondaryTxtDark),
                      onPressed: () {
                        _controller.clear();
                        setState(() {});
                      },
                    )
                  : null,
              hintStyle: const TextStyle(color: secondaryTxtDark, fontSize: 17),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              itemCount: homeFilters.length,
              itemBuilder: (context, index) {
                return FilterChipWidget(
                  label: homeFilters[index].label,
                  isSelected: _selectedFilterIndex == index,
                  onTap: () => setState(() => _selectedFilterIndex = index),
                );
              },
            ),
          ),
          const Divider(color: dividerColor, height: 1, thickness: 0.5),
          if (query.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 14, 15, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Recent Searches",
                    style: TextStyle(
                      color: secondaryTxtDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (_recentSearches.isNotEmpty)
                    GestureDetector(
                      onTap: _clearRecentSearches,
                      child: const Text(
                        "Clear All",
                        style: TextStyle(
                          color: unreadBadge,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: 90,
              child: _recentSearches.isEmpty
                  ? Center(
                      child: Text(
                        "No recent searches",
                        style: _emptyStyle,
                      ),
                    )
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      itemCount: _recentSearches.length,
                      itemBuilder: (context, index) {
                        return _buildRecentSearch(_recentSearches[index]);
                      },
                    ),
            ),
          ] else ...[
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Text(
                        "No results found",
                        style: _emptyStyle,
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        return _buildSearchResultTile(results[index]);
                      },
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
