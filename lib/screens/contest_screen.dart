import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testbench/model/contest.dart';
import 'package:testbench/model/question.dart';
import 'package:testbench/provider/user_provider.dart';
import 'package:testbench/screens/coding_screen_util.dart';
import 'package:testbench/screens/home_screen.dart';
import 'package:testbench/services/api_service.dart';
import 'package:testbench/widgets/editor_screen_wigets.dart';

class ContestScreen extends StatefulWidget {
  final List<Question> questions;
  final Contest contest;

  const ContestScreen({
    super.key,
    required this.questions,
    required this.contest,
  });

  @override
  State<ContestScreen> createState() => _ContestScreenState();
}

class _ContestScreenState extends State<ContestScreen> {
  late List<Question> que;
  late List<String> results;
  late bool isSubmitting;
  late List<TextEditingController> codeControllers;
  late int index;

  Future<void> handleSubmit() async {
    setState(() => isSubmitting = true);
    final res = await ApiService.submitCode(
      sourceCode: codeControllers[index].text,
      languageId: 62, // Assuming Java
      questionId: que[index].id,
    );
    setState(() {
      results[index] = res;
      isSubmitting = false;
    });
  }

  Future<void> handleContestSubmit() async {
    setState(() => isSubmitting = true);
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final userId = userProvider.user?.id;
    final contestId = widget.contest.id;

    int score = 0;
    for (int i = 0; i < results.length; i++) {
      final summary = extractTestSummary(results[i]);
      final passed = summary['passed']!;
      final total = summary['total']!;
      final percentage = total == 0 ? 0.0 : passed / total;
      score += (percentage * 100).toInt();
    }
    score = (score / results.length).toInt();

    final now = DateTime.now();
    final contestEndTime = widget.contest.startTime.add(
      Duration(minutes: widget.contest.duration),
    );

    showDialog(
      barrierDismissible: false,
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text("Submit Score- $score/100"),
            content:
                (contestEndTime.isAfter(now))
                    ? Text("Are you sure you want to submit the contest?")
                    : Text("Time is over Submit your final score."),
            actions: [
              if (contestEndTime.isAfter(now))
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Closes the dialog
                  },
                  child: const Text("Cancel"),
                ),
              ElevatedButton(
                onPressed: () async {
                  ApiService.submitContestResult(
                    contestId: contestId,
                    userId: userId!,
                    score: score,
                  );
                  Navigator.popUntil(
                    context,
                    (route) =>
                        route is MaterialPageRoute &&
                        route.builder(context) is HomeScreen,
                  );
                },
                child: const Text("Submit"),
              ),
            ],
          ),
    );

    setState(() {
      isSubmitting = false;
    });
  }

  @override
  void initState() {
    super.initState();
    que = widget.questions;
    results = List<String>.filled(que.length, '', growable: false);
    isSubmitting = false;
    index = 0; // Assuming you want to start with the first question
    codeControllers = List<TextEditingController>.generate(
      que.length,
      (i) => TextEditingController(text: que[i].solutionTemplate),
    );
  }

  @override
  void dispose() {
    codeControllers.forEach((controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CodingScreenUtil(
        result: results[index],
        question: que[index],
        codeController: codeControllers[index],
        isSubmitting: isSubmitting,
        handleSubmit: handleSubmit,
        isContest: true, // Indicating this is a contest screen
        handleContestSubmit: handleContestSubmit,
        startTime: widget.contest.startTime,
        durationInMinutes: widget.contest.duration,
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(top: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    index > 0 ? Colors.green : Colors.grey.shade400,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              onPressed:
                  index > 0
                      ? () {
                        setState(() {
                          index--;
                        });
                      }
                      : null,
              icon: const Icon(Icons.arrow_back),
              label: const Text("Previous"),
            ),
            const SizedBox(width: 16),
            Text(
              "Q. ${index + 1} / ${que.length}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(width: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    index < que.length - 1
                        ? Colors.green
                        : Colors.grey.shade400,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              onPressed:
                  index < que.length - 1
                      ? () {
                        setState(() {
                          index++;
                        });
                      }
                      : null,
              icon: const Icon(Icons.arrow_forward),
              label: const Text("Next"),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
    );
  }
}
