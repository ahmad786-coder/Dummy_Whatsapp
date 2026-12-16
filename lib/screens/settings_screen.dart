import 'package:flutter/material.dart';

import '../contents/dummy_data.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar.dart';

/// "You" tab: profile card, dark-mode toggle and settings sections.
/// Each section opens a detail page with working local toggles.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;

  bool get _isDark => widget.themeMode == ThemeMode.dark;

  void _openSection(String title, List<_SettingToggle> toggles) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            _SettingsDetailScreen(title: title, toggles: toggles),
      ),
    );
  }

  void _editProfile() {
    final TextEditingController aboutController =
        TextEditingController(text: DummyData.myAbout);
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Edit profile'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                DummyData.myName,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),
              Text(
                DummyData.myPhone,
                style: TextStyle(color: WaColors.secondaryText(context)),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: aboutController,
                decoration: const InputDecoration(labelText: 'About'),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profile saved locally (demo)'),
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search settings',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Search is demo-only')),
            ),
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: const InitialsAvatar(
              initials: 'A',
              colorValue: DummyData.myColor,
              radius: 30,
            ),
            title: const Text(
              DummyData.myName,
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
            ),
            subtitle: const Text('${DummyData.myAbout}\n${DummyData.myPhone}'),
            isThreeLine: true,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                IconButton(
                  icon: const Icon(Icons.qr_code, color: WaColors.teal),
                  tooltip: 'My QR code',
                  onPressed: () =>
                      ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('QR code is demo-only')),
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
            onTap: _editProfile,
          ),
          const Divider(),
          _tile(
            icon: Icons.key_outlined,
            title: 'Account',
            subtitle: 'Security notifications, change number',
            onTap: () => _openSection('Account', <_SettingToggle>[
              _SettingToggle('Security notifications', true),
              _SettingToggle('Two-step verification', false),
            ]),
          ),
          _tile(
            icon: Icons.lock_outline,
            title: 'Privacy',
            subtitle: 'Blocked contacts, disappearing messages',
            onTap: () => _openSection('Privacy', <_SettingToggle>[
              _SettingToggle('Read receipts', true),
              _SettingToggle('Last seen visible to everyone', false),
              _SettingToggle('Profile photo visible to everyone', true),
            ]),
          ),
          _tile(
            icon: Icons.chat_bubble_outline,
            title: 'Chats',
            subtitle: 'Theme, wallpapers, chat history',
            onTap: () => _openSection('Chats', <_SettingToggle>[
              _SettingToggle('Enter key sends message', false),
              _SettingToggle('Media visibility', true),
              _SettingToggle('Keep chats archived', true),
            ]),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_outlined),
            title: const Text('Notifications'),
            subtitle: const Text('Message, group and call tones'),
            value: _notifications,
            activeColor: WaColors.teal,
            onChanged: (bool v) => setState(() => _notifications = v),
          ),
          SwitchListTile(
            key: const ValueKey<String>('darkModeSwitch'),
            secondary: const Icon(Icons.dark_mode_outlined),
            title: const Text('Dark mode'),
            subtitle: Text(_isDark ? 'On' : 'Off (light theme)'),
            value: _isDark,
            activeColor: WaColors.teal,
            onChanged: (bool v) => widget
                .onThemeModeChanged(v ? ThemeMode.dark : ThemeMode.light),
          ),
          _tile(
            icon: Icons.storage_outlined,
            title: 'Storage and data',
            subtitle: 'Network usage, auto-download',
            onTap: () => _openSection('Storage and data', <_SettingToggle>[
              _SettingToggle('Auto-download photos on mobile data', false),
              _SettingToggle('Auto-download on Wi-Fi', true),
              _SettingToggle('Use less data for calls', false),
            ]),
          ),
          _tile(
            icon: Icons.language_outlined,
            title: 'App language',
            subtitle: 'English (device language)',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Language picker is demo-only')),
            ),
          ),
          _tile(
            icon: Icons.help_outline,
            title: 'Help',
            subtitle: 'Help centre, contact us, privacy policy',
            onTap: () => _showAbout(context),
          ),
          _tile(
            icon: Icons.group_outlined,
            title: 'Invite a friend',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Invites are demo-only')),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About this clone'),
            subtitle: const Text(
              'UI clone for learning. Not affiliated with WhatsApp or Meta.',
            ),
            onTap: () => _showAbout(context),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'WhatsApp UI Clone · v1.0.0',
              style: TextStyle(color: WaColors.secondaryText(context)),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontSize: 16.5)),
      subtitle: subtitle == null ? null : Text(subtitle),
      onTap: onTap,
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'WhatsApp UI Clone',
      applicationVersion: '1.0.0',
      applicationLegalese:
          'A UI clone built with Flutter for learning purposes only.\n\n'
          'This app is NOT affiliated with, endorsed by, or connected to '
          'WhatsApp LLC or Meta Platforms, Inc. It does not connect to '
          'WhatsApp servers and cannot send or receive real messages. '
          'All names, chats and calls shown are dummy data.',
    );
  }
}

class _SettingToggle {
  _SettingToggle(this.label, this.value);

  final String label;
  bool value;
}

class _SettingsDetailScreen extends StatefulWidget {
  const _SettingsDetailScreen({required this.title, required this.toggles});

  final String title;
  final List<_SettingToggle> toggles;

  @override
  State<_SettingsDetailScreen> createState() => _SettingsDetailScreenState();
}

class _SettingsDetailScreenState extends State<_SettingsDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        children: <Widget>[
          ...widget.toggles.map(
            (_SettingToggle toggle) => SwitchListTile(
              title: Text(toggle.label),
              value: toggle.value,
              activeColor: WaColors.teal,
              onChanged: (bool v) => setState(() => toggle.value = v),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'These switches only change local demo state. '
              'Nothing is saved to any server.',
            ),
          ),
        ],
      ),
    );
  }
}
