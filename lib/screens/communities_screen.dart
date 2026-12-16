import 'package:flutter/material.dart';

import '../contents/dummy_data.dart';
import '../models/chat.dart';
import '../theme/app_theme.dart';

/// Communities tab with a working "create community" dialog (local only).
class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key});

  @override
  State<CommunitiesScreen> createState() => _CommunitiesScreenState();
}

class _CommunitiesScreenState extends State<CommunitiesScreen> {
  Future<void> _createCommunity() async {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController descController = TextEditingController();
    final bool? created = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('New community'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: nameController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Community name',
                  hintText: 'e.g. Study Group',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'What is this community about?',
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Create'),
            ),
          ],
        );
      },
    );
    if (created == true && nameController.text.trim().isNotEmpty) {
      setState(() {
        DummyData.communities.insert(
          0,
          Community(
            name: nameController.text.trim(),
            description: descController.text.trim().isEmpty
                ? 'New community'
                : descController.text.trim(),
            members: '1 member',
            colorValue: 0xFF008069,
            announcement: 'Welcome to the community!',
            announcementTime: 'Just now',
          ),
        );
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Community created (local only)')),
        );
      }
    }
    nameController.dispose();
    descController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Communities',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),
        ),
        actions: <Widget>[
          PopupMenuButton<String>(
            onSelected: (String value) =>
                ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$value (demo)')),
            ),
            itemBuilder: (BuildContext context) =>
                const <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                  value: 'Settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          ListTile(
            leading: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: WaColors.searchField(context),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.groups, size: 28),
                ),
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: Container(
                    decoration: BoxDecoration(
                      color: WaColors.green,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: WaColors.scaffold(context),
                        width: 2,
                      ),
                    ),
                    child: const Icon(Icons.add, size: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
            title: const Text(
              'New community',
              style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w600),
            ),
            onTap: _createCommunity,
          ),
          const Divider(height: 24),
          ...DummyData.communities.map(
            (Community community) => _CommunityCard(
              community: community,
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${community.name} is demo-only'),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _CommunityCard extends StatelessWidget {
  const _CommunityCard({required this.community, required this.onTap});

  final Community community;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Color(community.colorValue),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      community.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        community.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        community.members,
                        style: TextStyle(
                          color: WaColors.secondaryText(context),
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: WaColors.chipSelected(context),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.campaign, color: WaColors.teal),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Announcements',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        community.announcement,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: WaColors.secondaryText(context),
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  community.announcementTime,
                  style: TextStyle(
                    color: WaColors.secondaryText(context),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              community.description,
              style: TextStyle(
                color: WaColors.secondaryText(context),
                fontSize: 13.5,
              ),
            ),
            const Divider(height: 28),
          ],
        ),
      ),
    );
  }
}
