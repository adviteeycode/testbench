import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:window_manager/window_manager.dart';

class ExitAwareWrapper extends StatefulWidget {
  final Widget child;

  const ExitAwareWrapper({super.key, required this.child});

  @override
  State<ExitAwareWrapper> createState() => _ExitAwareWrapperState();
}

class _ExitAwareWrapperState extends State<ExitAwareWrapper>
    with WindowListener {
  @override
  void initState() {
    super.initState();
    windowManager.addListener(this);
    // Capture Esc key
    RawKeyboard.instance.addListener(_handleKey);
  }

  void _handleKey(RawKeyEvent event) {
    if (event.logicalKey == LogicalKeyboardKey.escape &&
        event is RawKeyDownEvent) {
      _confirmExit();
    }
  }

  Future<void> _confirmExit() async {
    final shouldExit = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder:
          (_) => AlertDialog(
            title: const Text("Exit TestBench Application"),
            content: const Text(
              "Are you sure you want to exit the application?",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text("Exit"),
              ),
            ],
          ),
    );

    if (shouldExit == true) {
      exit(0);
    }
  }

  @override
  Future<bool> onWindowClose() async {
    _confirmExit(); // Show dialog instead of closing directly
    return false; // Prevent auto-close
  }

  @override
  void dispose() {
    RawKeyboard.instance.removeListener(_handleKey);
    windowManager.removeListener(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
