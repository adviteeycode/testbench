import 'package:flutter/material.dart';
import 'package:testbench/widgets/gauge_indecator_widget.dart';

Widget infoChip(String label, String value, IconData icon) {
  Color color = Colors.blueGrey;
  if (label == "Difficulty") {
    if (value == "Easy") {
      color = Colors.green;
    } else if (value == "Medium") {
      color = Colors.orange;
    } else if (value == "Hard") {
      color = Colors.red;
    }
  } else if (label == "Topics") {
    color = Colors.indigo;
  }
  return Chip(
    avatar: Icon(icon, size: 18, color: Colors.white),
    backgroundColor: color,
    labelPadding: const EdgeInsets.symmetric(horizontal: 4),
    label: Text(
      "$label: $value",
      style: const TextStyle(color: Colors.white, fontSize: 12),
    ),
  );
}

/////////////////////////////////////////////////////////////////////////////
///  Extracts the test summary from the result string.
Map<String, int> extractTestSummary(String result) {
  final summaryRegex = RegExp(r'Summary:\s*(\d+)\s*/\s*(\d+)');
  final match = summaryRegex.firstMatch(result);

  if (match != null) {
    final passed = int.tryParse(match.group(1) ?? '') ?? 0;
    final total = int.tryParse(match.group(2) ?? '') ?? 0;
    return {'passed': passed, 'total': total};
  }

  return {'passed': 0, 'total': 0};
}

Widget visualRepresentation(String result) {
  final summary = extractTestSummary(result);
  final passed = summary['passed']!;
  final total = summary['total']!;
  final percentage = total == 0 ? 0.0 : passed / total;
  return Column(
    children: [
      GaugeMeter(percentage: percentage),
      Text(
        'Tests Passed: $passed / $total',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color:
              percentage >= .7
                  ? Colors.green
                  : percentage > .50
                  ? Colors.amber[800]
                  : Colors.red,
        ),
      ),
    ],
  );
}
