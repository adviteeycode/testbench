import 'dart:async';
import 'package:flutter/material.dart';

class ContestTimer extends StatefulWidget {
  final DateTime startTime;
  final int durationInMinutes;
  final VoidCallback onTimeUp;

  const ContestTimer({
    super.key,
    required this.startTime,
    required this.durationInMinutes,
    required this.onTimeUp,
  });

  @override
  State<ContestTimer> createState() => _ContestTimerState();
}

class _ContestTimerState extends State<ContestTimer> {
  late Timer _timer;
  late Duration _remaining;

  DateTime get _endTime =>
      widget.startTime.add(Duration(minutes: widget.durationInMinutes));

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _updateRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateRemaining();
    });
  }

  void _updateRemaining() {
    final now = DateTime.now();
    final endTime = _endTime;
    final diff = endTime.difference(now);

    if (diff <= Duration.zero) {
      _timer.cancel();
      widget.onTimeUp(); // Auto-submit here
      setState(() {
        _remaining = Duration.zero;
      });
    } else {
      setState(() {
        _remaining = diff;
      });
    }
  }

  Widget _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return Row(
      children: [
        Icon(
          Icons.timer_outlined  ,
          color: hours == '00' && minutes == "00" ? Colors.red : Colors.green,
        ),
        const SizedBox(width: 6),
        Text(
          "$hours:$minutes:$seconds",
          style: TextStyle(
            color: hours == '00' && minutes == "00" ? Colors.red : Colors.green,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,

        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(children: [_formatDuration(_remaining)]),
    );
  }
}
