import 'package:flutter/material.dart';

import '../models/chat.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar.dart';
import 'call_screen.dart';

/// Contact / group info page opened from the chat header.
class ContactInfoScreen extends StatefulWidget {
  const ContactInfoScreen({super.key, required this.chat});

  final Chat chat;

  @override
  State<ContactInfoScreen> createState() => _ContactInfoScreenState();
}

class _ContactInfoScreenState extends State<ContactInfoScreen> {
  @override
  Widget build(BuildContext context) {
    final Chat chat = widget.chat;
    return Scaffold(
      appBar: AppBar(title: Text(chat.isGroup ? 'Group info' : 'Contact info')),
      body: ListView(
        children: <Widget>[
          const SizedBox(height: 24),
          Center(
            child: InitialsAvatar(
              initials: chat.initials,
              colorValue: chat.colorValue,
              radius: 56,
              isGroup: chat.isGroup,
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              chat.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              chat.isGroup
                  ? 'Group · ${chat.members.length} participants'
                  : chat.phone,
              style: TextStyle(
                fontSize: 15,
                color: WaColors.secondaryText(context),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _ActionButton(
                icon: Icons.call,
                label: 'Audio',
                onTap: () => _openCall(context, false),
              ),
              _ActionButton(
                icon: Icons.videocam,
                label: 'Video',
                onTap: () => _openCall(context, true),
              ),
              _ActionButton(
                icon: Icons.search,
                label: 'Search',
                onTap: () => _snack(context, 'Search in chat (demo)'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          ListTile(
            title: Text(
              chat.about,
              style: const TextStyle(fontSize: 16),
            ),
            subtitle: const Text('About'),
          ),
          const Divider(),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_off_outlined),
            title: const Text('Mute notifications'),
            value: chat.isMuted,
            activeColor: WaColors.teal,
            onChanged: (bool v) => setState(() => chat.isMuted = v),
          ),
          ListTile(
            leading: const Icon(Icons.image_outlined),
            title: const Text('Media, links and docs'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  '128',
                  style: TextStyle(color: WaColors.secondaryText(context)),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
            onTap: () => _snack(context, 'No real media in this clone'),
          ),
          ListTile(
            leading: const Icon(Icons.star_border),
            title: const Text('Starred messages'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _snack(context, 'No starred messages yet'),
          ),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text('Encryption'),
            subtitle: const Text(
              'Messages are end-to-end encrypted in the real app. '
              'This clone stores nothing.',
            ),
            onTap: () {},
          ),
          if (chat.isGroup) ...<Widget>[
            const Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
              child: Text(
                '${chat.members.length} participants',
                style: TextStyle(
                  color: WaColors.secondaryText(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ...chat.members.map(
              (String member) => ListTile(
                leading: InitialsAvatar(
                  initials: member == 'You'
                      ? 'A'
                      : member
                          .split(' ')
                          .map((String p) => p.isEmpty ? '' : p[0])
                          .take(2)
                          .join()
                          .toUpperCase(),
                  colorValue: 0xFF607D8B,
                  radius: 20,
                ),
                title: Text(member),
                subtitle: Text(member == 'You' ? 'You' : 'Hey there!'),
              ),
            ),
          ],
          const Divider(),
          ListTile(
            leading: const Icon(Icons.block, color: Color(0xFFEA0038)),
            title: Text(
              chat.isGroup ? 'Exit group' : 'Block ${chat.name}',
              style: const TextStyle(color: Color(0xFFEA0038)),
            ),
            onTap: () => _snack(context, 'Demo only — nobody was blocked'),
          ),
          ListTile(
            leading: const Icon(Icons.thumb_down_outlined,
                color: Color(0xFFEA0038)),
            title: Text(
              chat.isGroup ? 'Report group' : 'Report ${chat.name}',
              style: const TextStyle(color: Color(0xFFEA0038)),
            ),
            onTap: () => _snack(context, 'Demo only — nothing was reported'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  void _openCall(BuildContext context, bool video) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => CallScreen(
          name: widget.chat.name,
          colorValue: widget.chat.colorValue,
          initials: widget.chat.initials,
          isVideo: video,
        ),
      ),
    );
  }

  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(text)));
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: WaColors.divider(context)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: <Widget>[
            Icon(icon, color: WaColors.teal, size: 26),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
