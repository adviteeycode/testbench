import 'dart:async';
import 'package:flutter/material.dart';

class ContestClock extends StatefulWidget {
  final DateTime startTime;
  final int duration; // duration in minutes
  final VoidCallback? refresh;

  const ContestClock({
    super.key,
    required this.startTime,
    required this.duration,
    this.refresh,
  });

  @override
  State<ContestClock> createState() => _ContestClockState();
}

class _ContestClockState extends State<ContestClock> {
  late Timer _timer;
  late Duration _remaining;
  late DateTime _endTime;

  @override
  void initState() {
    super.initState();
    _endTime = widget.startTime.add(Duration(minutes: widget.duration));
    _updateRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateRemaining();
    });
  }

  void _updateRemaining() {
    final now = DateTime.now();
    setState(() {
      if (now.isBefore(widget.startTime)) {
        _remaining = widget.startTime.difference(now); // before start
      } else if (now.isBefore(_endTime)) {
        _remaining = _endTime.difference(now); // contest running
      } else {
        _remaining = Duration.zero; // contest over
      }
    });
  }

  String _formatDuration(Duration duration) {
    final now = DateTime.now();
    if (now.isBefore(widget.startTime)) {
      // Contest has not started
      return "Starts in ${_formatTime(duration)}";
    } else if (now.isBefore(_endTime)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.refresh?.call();
      });
      return "Time left: ${_formatTime(duration)}";
    } else {
      // Contest is over
      return "Contest is over";
    }
  }

  String _formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatDuration(_remaining),
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.blueAccent,
      ),
    );
  }
}
