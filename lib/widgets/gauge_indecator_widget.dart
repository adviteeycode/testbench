import 'package:flutter/material.dart';
import 'package:gauge_indicator/gauge_indicator.dart';

class GaugeMeter extends StatelessWidget {
  final double percentage; // Should be in range 0.0 to 1.0

  const GaugeMeter({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    final int displayValue = (percentage * 100).clamp(0, 100).toInt();

    return SizedBox(
      width: 320,
      // height: 200,
      child: AnimatedRadialGauge(
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeInOutBack,
        radius: 130,
        value: displayValue.toDouble(),
        axis: GaugeAxis(
          min: 0,
          max: 100,
          degrees: 200,
          style: GaugeAxisStyle(
            thickness: 34,
            background: const Color(0xFFEEEEEE),
            segmentSpacing: 3,
            cornerRadius: Radius.circular(12),
          ),
          pointer: GaugePointer.needle(
            width: 15,
            height: 120,
            color: Colors.indigoAccent,
            borderRadius: 4,
          ),
          segments: [
            GaugeSegment(
              from: 0,
              to: 50,
              color: const Color(0xFFFF6B6B),
              cornerRadius: Radius.circular(8),
            ),
            GaugeSegment(
              from: 50,
              to: 75,
              color: const Color(0xFFFFC260),
              cornerRadius: Radius.circular(8),
            ),
            GaugeSegment(
              from: 75,
              to: 100,
              color: const Color(0xFF66BB6A),
              cornerRadius: Radius.circular(8),
            ),
          ],
        ),
        builder:
            (context, child, value) => Column(
              children: [
                const Icon(Icons.bolt_rounded, size: 55, color: Colors.amber),
                const SizedBox(height: 8),
              ],
            ),
      ),
    );
  }
}
