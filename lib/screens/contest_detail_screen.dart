import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:testbench/model/contest.dart';
import 'package:testbench/model/result.dart';
import 'package:testbench/provider/user_provider.dart';
import 'package:testbench/screens/contest_screen.dart';
import 'package:testbench/services/api_service.dart';
import 'package:testbench/widgets/contest_clock.dart';

class ContestDetailScreen extends StatefulWidget {
  final int contestId;

  const ContestDetailScreen({super.key, required this.contestId});

  @override
  State<ContestDetailScreen> createState() => _ContestDetailScreenState();
}

class _ContestDetailScreenState extends State<ContestDetailScreen> {
  late Future<Contest> _contest;
  late Future<List<Result>> _leaderBoard;
  late Future<List<Result>> _results;

  @override
  void initState() {
    super.initState();
    _contest = ApiService.fetchContestById(widget.contestId);
    _leaderBoard = ApiService.getLeaderBoard(widget.contestId);
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final userId = userProvider.user?.id;
    _results = ApiService.getResultOfContestOfAUser(widget.contestId, userId!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FE), // soft background
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF4F46E5),
        elevation: 4,
        centerTitle: true,
        title: const Text(
          'Contest-details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<Contest>(
          future: _contest,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final contest = snapshot.data!;
            final now = DateTime.now();
            final contestStart = contest.startTime;
            final contestEnd = contest.startTime.add(
              Duration(minutes: contest.duration),
            );

            final isRunning =
                now.isAfter(contestStart) && now.isBefore(contestEnd);

            return Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            children: [
                              Text(
                                contest.title,
                                textAlign: TextAlign.center,
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.indigo.shade800,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.schedule,
                                    color: Colors.indigo,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Start Time: ${DateFormat('yyyy-MM-dd – kk:mm').format(contest.startTime)}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.timer, color: Colors.indigo),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Duration: ${contest.duration} minutes",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.list_alt,
                                    color: Colors.indigo,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Questions: ${contest.questions.length}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Divider(thickness: 1),
                              const SizedBox(height: 8),
                              ContestClock(
                                startTime: contest.startTime,
                                duration: contest.duration,
                                refresh: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => ContestScreen(
                                            questions: contest.questions,
                                            contest: contest,
                                          ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        "Your Submissions:-",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      FutureBuilder<List<Result>>(
                        future: _results,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Padding(
                              padding: EdgeInsets.only(bottom: 16),
                              child: CircularProgressIndicator(),
                            );
                          } else if (snapshot.hasError) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Text('Error fetching your result'),
                            );
                          }

                          final resultList = snapshot.data!;
                          if (resultList.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.only(bottom: 16),
                              child: Text("You haven't submitted yet."),
                            );
                          }

                          final result = resultList.first;

                          return Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            margin: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const Text(
                                        " Your Score",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black54,
                                        ),
                                      ),
                                      Text(
                                        "${result.score}/100",
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF4F46E5),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text("-", style: TextStyle(fontSize: 33)),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      const Text(
                                        "Submitted At",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black54,
                                        ),
                                      ),
                                      Text(
                                        DateFormat(
                                          'hh:mm a',
                                        ).format(result.submittedAt),
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.play_arrow),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                isRunning
                                    ? Colors.indigo.shade700
                                    : Colors.grey.shade400,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed:
                              isRunning
                                  ? () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => ContestScreen(
                                              questions: contest.questions,
                                              contest: contest,
                                            ),
                                      ),
                                    );
                                  }
                                  : null,
                          label: const Text(
                            "Enter Contest",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                VerticalDivider(),
                Expanded(
                  child: FutureBuilder<List<Result>>(
                    future: _leaderBoard,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }

                      final results = snapshot.data!;
                      if (results.isEmpty) {
                        return const Center(child: Text("No submissions yet."));
                      }

                      return Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Leaderboard",
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.indigo.shade800,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: const [
                                  Expanded(
                                    child: Text(
                                      "Rank",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      "Name",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "Score",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "Time",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(),
                              Expanded(
                                child: ListView.separated(
                                  itemCount: results.length,
                                  separatorBuilder: (_, __) => const Divider(),
                                  itemBuilder: (context, index) {
                                    final result = results[index];
                                    return Row(
                                      children: [
                                        Expanded(child: Text("${index + 1}")),
                                        Expanded(
                                          flex: 2,
                                          child: Text(result.name),
                                        ),
                                        Expanded(
                                          child: Text("${result.score}/100"),
                                        ),
                                        Expanded(
                                          child: Text(
                                            DateFormat(
                                              'hh:mm a',
                                            ).format(result.submittedAt),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
