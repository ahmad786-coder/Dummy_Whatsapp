import 'dart:async';

import 'package:flutter/material.dart';

import '../contents/dummy_data.dart';
import '../models/chat.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar.dart';

/// Updates tab: my status, recent / viewed status rings and channels.
class StatusScreen extends StatefulWidget {
  const StatusScreen({super.key});

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  Future<void> _openStatus(StatusUpdate status) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => StatusViewerScreen(status: status),
      ),
    );
    if (mounted) setState(() {});
  }

  void _addStatus() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: WaColors.scaffold(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: WaColors.green,
                  child: Icon(Icons.photo_camera, color: Colors.white),
                ),
                title: const Text('Camera'),
                subtitle: const Text('Photo and video status (demo)'),
                onTap: () => Navigator.of(sheetContext).pop(),
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: WaColors.teal,
                  child: Icon(Icons.text_fields, color: Colors.white),
                ),
                title: const Text('Text'),
                subtitle: const Text('Write a text status (demo)'),
                onTap: () => Navigator.of(sheetContext).pop(),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<StatusUpdate> recent =
        DummyData.statuses.where((StatusUpdate s) => !s.viewed).toList();
    final List<StatusUpdate> viewed =
        DummyData.statuses.where((StatusUpdate s) => s.viewed).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Updates',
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
                  value: 'Status privacy', child: Text('Status privacy')),
              PopupMenuItem<String>(
                  value: 'Create channel', child: Text('Create channel')),
              PopupMenuItem<String>(
                  value: 'Settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          FloatingActionButton.small(
            heroTag: 'status-text',
            backgroundColor: WaColors.searchField(context),
            foregroundColor: WaColors.primaryText(context),
            onPressed: _addStatus,
            tooltip: 'Text status',
            child: const Icon(Icons.edit),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'status-camera',
            onPressed: _addStatus,
            tooltip: 'Add status',
            child: const Icon(Icons.photo_camera),
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          const _SectionHeader('Status'),
          ListTile(
            leading: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                const InitialsAvatar(
                  initials: 'A',
                  colorValue: DummyData.myColor,
                  radius: 26,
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
              'My status',
              style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w600),
            ),
            subtitle: const Text('Tap to add status update'),
            onTap: _addStatus,
          ),
          if (recent.isNotEmpty) const _SectionHeader('Recent updates'),
          ...recent.map(
            (StatusUpdate s) => _StatusTile(
              status: s,
              onTap: () => _openStatus(s),
            ),
          ),
          if (viewed.isNotEmpty) const _SectionHeader('Viewed updates'),
          ...viewed.map(
            (StatusUpdate s) => _StatusTile(
              status: s,
              onTap: () => _openStatus(s),
            ),
          ),
          const Divider(height: 32),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Row(
              children: <Widget>[
                const Expanded(
                  child: Text(
                    'Channels',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Explore is demo-only')),
                  ),
                  child: const Text('Explore'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              'Stay updated on topics that matter to you. '
              'Find channels to follow below.',
              style: TextStyle(color: WaColors.secondaryText(context)),
            ),
          ),
          ...DummyData.channels.map(
            (ChannelSuggestion channel) => ListTile(
              leading: InitialsAvatar(
                initials: channel.initials,
                colorValue: channel.colorValue,
                radius: 24,
              ),
              title: Row(
                children: <Widget>[
                  Flexible(
                    child: Text(
                      channel.name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.verified, size: 16, color: WaColors.green),
                ],
              ),
              subtitle: Text(channel.followers),
              trailing: FilledButton.tonal(
                onPressed: () =>
                    setState(() => channel.following = !channel.following),
                child: Text(channel.following ? 'Following' : 'Follow'),
              ),
            ),
          ),
          const SizedBox(height: 90),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: WaColors.secondaryText(context),
        ),
      ),
    );
  }
}

class _StatusTile extends StatelessWidget {
  const _StatusTile({required this.status, required this.onTap});

  final StatusUpdate status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: InitialsAvatar(
        initials: status.initials,
        colorValue: status.colorValue,
        radius: 24,
        ringColor: status.viewed
            ? WaColors.secondaryText(context).withOpacity(0.5)
            : WaColors.green,
      ),
      title: Text(
        status.name,
        style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w600),
      ),
      subtitle: Text(status.timeAgo),
      onTap: onTap,
    );
  }
}

/// Full-screen status viewer with segmented progress bars.
class StatusViewerScreen extends StatefulWidget {
  const StatusViewerScreen({super.key, required this.status});

  final StatusUpdate status;

  @override
  State<StatusViewerScreen> createState() => _StatusViewerScreenState();
}

class _StatusViewerScreenState extends State<StatusViewerScreen> {
  Timer? _timer;
  int _index = 0;
  double _progress = 0;
  bool _liked = false;
  final TextEditingController _replyController = TextEditingController();

  static const Duration _segmentDuration = Duration(seconds: 4);

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 50), (Timer t) {
      if (!mounted) return;
      _progress += 50 / _segmentDuration.inMilliseconds;
      if (_progress >= 1) {
        _next();
      } else {
        setState(() {});
      }
    });
  }

  void _next() {
    if (_index < widget.status.captions.length - 1) {
      setState(() {
        _index++;
        _progress = 0;
      });
    } else {
      widget.status.viewed = true;
      _timer?.cancel();
      Navigator.of(context).pop();
    }
  }

  void _previous() {
    setState(() {
      if (_index > 0) _index--;
      _progress = 0;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _replyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final StatusUpdate status = widget.status;
    final List<Color> gradients = <Color>[
      Color(status.colorValue),
      WaColors.darkTeal,
    ];
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradients,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      status.captions[_index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Tap zones: left = previous, right = next.
            Positioned.fill(
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: _previous,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: _next,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                  child: Row(
                    children: List<Widget>.generate(
                      status.captions.length,
                      (int i) => Expanded(
                        child: Container(
                          height: 3,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.35),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: i < _index
                                ? 1
                                : (i == _index ? _progress.clamp(0, 1) : 0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: InitialsAvatar(
                    initials: status.initials,
                    colorValue: status.colorValue,
                    radius: 20,
                  ),
                  title: Text(
                    status.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    status.timeAgo,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () {
                      status.viewed = true;
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 14),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: TextField(
                          controller: _replyController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Reply to ${status.name}...',
                            hintStyle:
                                const TextStyle(color: Colors.white70),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(26),
                              borderSide:
                                  const BorderSide(color: Colors.white54),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(26),
                              borderSide:
                                  const BorderSide(color: Colors.white54),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _liked ? Icons.favorite : Icons.favorite_border,
                          color: _liked ? Colors.redAccent : Colors.white,
                          size: 28,
                        ),
                        onPressed: () => setState(() => _liked = !_liked),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.white),
                        onPressed: () {
                          if (_replyController.text.trim().isEmpty) return;
                          _replyController.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Reply sent (demo only)'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
