import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/avatar.dart';

/// Fake in-call screen (voice or video). No real calling happens.
class CallScreen extends StatefulWidget {
  const CallScreen({
    super.key,
    required this.name,
    required this.colorValue,
    required this.initials,
    this.isVideo = false,
  });

  final String name;
  final int colorValue;
  final String initials;
  final bool isVideo;

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  Timer? _timer;
  int _seconds = 0;
  bool _muted = false;
  bool _speaker = false;
  bool _cameraOff = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (mounted) setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _elapsed {
    final int m = _seconds ~/ 60;
    final int s = _seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void _endCall() {
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Call ended · $_elapsed (demo only)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.lock, size: 14, color: Colors.white54),
                SizedBox(width: 4),
                Text(
                  'End-to-end encrypted (demo)',
                  style: TextStyle(color: Colors.white54, fontSize: 12.5),
                ),
              ],
            ),
            const Spacer(),
            if (widget.isVideo && !_cameraOff)
              Container(
                width: 220,
                height: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: <Color>[Color(0xFF075E54), Color(0xFF128C7E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    InitialsAvatar(
                      initials: widget.initials,
                      colorValue: widget.colorValue,
                      radius: 44,
                    ),
                    const SizedBox(height: 12),
                    const Icon(Icons.videocam, color: Colors.white70),
                  ],
                ),
              )
            else
              InitialsAvatar(
                initials: widget.initials,
                colorValue: widget.colorValue,
                radius: 64,
              ),
            const SizedBox(height: 20),
            Text(
              widget.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _seconds < 2 ? 'Calling…' : _elapsed,
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
            const Spacer(),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2C34),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  _CallButton(
                    icon: _speaker ? Icons.volume_up : Icons.volume_off,
                    label: 'Speaker',
                    active: _speaker,
                    onTap: () => setState(() => _speaker = !_speaker),
                  ),
                  if (widget.isVideo)
                    _CallButton(
                      icon: _cameraOff ? Icons.videocam_off : Icons.videocam,
                      label: 'Camera',
                      active: !_cameraOff,
                      onTap: () => setState(() => _cameraOff = !_cameraOff),
                    ),
                  _CallButton(
                    icon: _muted ? Icons.mic_off : Icons.mic,
                    label: 'Mute',
                    active: _muted,
                    onTap: () => setState(() => _muted = !_muted),
                  ),
                  _CallButton(
                    icon: Icons.call_end,
                    label: 'End',
                    background: const Color(0xFFEA0038),
                    onTap: _endCall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
    this.background,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Material(
          color: background ??
              (active ? WaColors.green : const Color(0xFF2A3942)),
          shape: const CircleBorder(),
          child: IconButton(
            icon: Icon(icon, color: Colors.white),
            onPressed: onTap,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}
