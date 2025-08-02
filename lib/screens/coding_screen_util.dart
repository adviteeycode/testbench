import 'package:flutter/material.dart';
import 'package:testbench/model/question.dart';
import 'package:testbench/widgets/code_editor_widgets.dart';
import 'package:testbench/widgets/contest_timer.dart';
import 'package:testbench/widgets/editor_screen_wigets.dart';

class CodingScreenUtil extends StatelessWidget {
  const CodingScreenUtil({
    super.key,
    required this.result,
    required this.question,
    required this.codeController,
    required this.isSubmitting,
    required this.handleSubmit,
    this.isContest = false,
    this.handleContestSubmit,
    this.startTime,
    this.durationInMinutes,
  });

  final Question question;
  final TextEditingController codeController;
  final bool isSubmitting;
  final VoidCallback handleSubmit;
  final String result;
  final bool isContest;
  final VoidCallback? handleContestSubmit;
  final DateTime? startTime;
  final int? durationInMinutes;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              (!isContest)
                  ? Material(
                    color: Colors.blueGrey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(
                              Icons.arrow_back_ios_new,
                              size: 16,
                              color: Colors.blueGrey,
                            ),
                            SizedBox(width: 4),
                            Text(
                              "Back",
                              style: TextStyle(
                                color: Colors.blueGrey,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  : ElevatedButton.icon(
                    onPressed: handleContestSubmit,
                    icon: const Icon(Icons.cloud_upload_outlined, size: 30),
                    label: const Text(
                      "Finish & Submit",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, // LeetCode-style blue
                      foregroundColor: Colors.white, // Icon and text color
                      elevation: 4,
                      shadowColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
              if (isContest)
                ContestTimer(
                  startTime: startTime!,
                  durationInMinutes: durationInMinutes!,
                  onTimeUp: handleContestSubmit!,
                ),
              isSubmitting
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton.icon(
                    onPressed: handleSubmit,
                    icon: const Icon(Icons.upload, size: 30),
                    label: const Text(
                      "Submit",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green, // LeetCode-style blue
                      foregroundColor: Colors.white, // Icon and text color
                      elevation: 4,
                      shadowColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

              const SizedBox(width: 360),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              // LEFT PANEL: Problem Description
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blueGrey[700],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${question.id}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                question.title,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                  color: Colors.blueGrey[700],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          question.explaination,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge!.copyWith(
                            fontSize: 16,
                            height: 1.5,
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          spacing: 16,
                          children: [
                            infoChip(
                              "Topics",
                              question.topics,
                              Icons.bookmark_outline,
                            ),
                            infoChip(
                              "Difficulty",
                              question.difficulty,
                              Icons.bolt_outlined,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Examples:",
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium!.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.blueGrey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  border: Border.all(color: Colors.blueGrey),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 8,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Example-1",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleSmall!.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blueGrey[700],
                                        ),
                                      ),
                                      // const SizedBox(height: 8),
                                      Divider(
                                        color: Colors.grey.shade300,
                                        thickness: 1,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Input: ",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey[700],
                                            ),
                                          ),
                                          Text(
                                            question.exampleInput1,
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              color: Colors.redAccent,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Output: ",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey[700],
                                            ),
                                          ),
                                          Text(
                                            question.exampleOutput1,
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.blueGrey),
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 8,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Example-2",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleSmall!.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blueGrey[700],
                                        ),
                                      ),
                                      // const SizedBox(height: 8),
                                      Divider(
                                        color: Colors.grey.shade300,
                                        thickness: 1,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Input: ",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey[700],
                                            ),
                                          ),
                                          Text(
                                            question.exampleInput2,
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              color: Colors.redAccent,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Output: ",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey[700],
                                            ),
                                          ),
                                          Text(
                                            question.exampleOutput2,
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  border: Border.all(color: Colors.blueGrey),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 8,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Example-3",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleSmall!.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blueGrey[700],
                                        ),
                                      ),
                                      // const SizedBox(height: 8),
                                      Divider(
                                        color: Colors.grey.shade300,
                                        thickness: 1,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Input: ",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey[700],
                                            ),
                                          ),
                                          Text(
                                            question.exampleInput3,
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              color: Colors.redAccent,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Output: ",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium!.copyWith(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey[700],
                                            ),
                                          ),
                                          Text(
                                            question.exampleOutput3,
                                            style: const TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 13,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Constraints:",
                              style: Theme.of(
                                context,
                              ).textTheme.titleMedium!.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            ...question.constraints
                                .split('\n')
                                .where((line) => line.trim().isNotEmpty)
                                .expand((line) {
                                  line = line.trim();

                                  final splitPoint =
                                      line.indexOf(';') != -1
                                          ? line.indexOf(';') + 1
                                          : (line.indexOf('.') != -1
                                              ? line.indexOf('.') + 1
                                              : -1);

                                  if (splitPoint != -1 &&
                                      splitPoint < line.length) {
                                    return [
                                      line.substring(0, splitPoint).trim(),
                                      line.substring(splitPoint).trim(),
                                    ];
                                  } else {
                                    return [line];
                                  }
                                })
                                .map((part) {
                                  final isConstraint =
                                      RegExp(
                                        r'^[0-9<>=*.\s\w\[\]]+;$',
                                      ).hasMatch(part) ||
                                      RegExp(
                                        r'^[0-9<>=*.\s\w\[\]]+$',
                                      ).hasMatch(part);

                                  return Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 4),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            isConstraint
                                                ? Colors.grey[100]
                                                : Colors.grey[50],
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                      ),
                                      child: Text(
                                        part,
                                        style: TextStyle(
                                          fontFamily: 'monospace',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  );
                                })
                                .toList(),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // RIGHT PANEL: Code Editor and Submission
              Expanded(
                flex: 3,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: CodeEditorWidget(
                          key: ValueKey(
                            question.id,
                          ), // forces rebuild when question changes
                          controller: codeController,
                        ),
                      ),

                      const SizedBox(height: 4),
                      if (result.isNotEmpty)
                        Expanded(
                          flex: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.blueGrey[50],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.blueGrey[300]!),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    70,
                                    65,
                                    65,
                                  ), // Terminal background color
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: const Color(0xFF3C3C3C),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.terminal,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                "Output",
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Expanded(
                                            child: SingleChildScrollView(
                                              child: Text(
                                                result,
                                                style: const TextStyle(
                                                  fontFamily: 'monospace',
                                                  fontSize: 13,
                                                  color: Color(
                                                    0xFFD4D4D4,
                                                  ), // Light grey terminal text
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [visualRepresentation(result)],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(height: 4),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
