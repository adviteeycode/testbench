import 'package:flutter/material.dart';
import 'package:testbench/model/contest.dart';
import 'package:testbench/screens/contest_detail_screen.dart';
import 'package:testbench/widgets/contest_clock.dart';
import '../model/question.dart';
import '../services/api_service.dart';
import '../screens/coding_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Question>> _futureQuestions;
  late Future<List<Contest>> _futureContests;

  @override
  void initState() {
    super.initState();
    _futureQuestions = ApiService.fetchQuestions();
    _futureContests = ApiService.fetchContests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF4F46E5),
        elevation: 4,
        centerTitle: true,
        title: const Text(
          '🏁 TestBench — Home',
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

      body: Row(
        children: [
          // Left Column — Questions
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "📘 Practice Questions",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: FutureBuilder<List<Question>>(
                      future: _futureQuestions,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text('Error: ${snapshot.error}'),
                          );
                        }

                        final questions = snapshot.data ?? [];

                        if (questions.isEmpty) {
                          return const Center(
                            child: Text("No questions available."),
                          );
                        }

                        return ListView.builder(
                          itemCount: questions.length,
                          itemBuilder: (context, index) {
                            final q = questions[index];
                            return Card(
                              elevation: 3,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                title: Text(
                                  q.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Difficulty: ${q.difficulty}',
                                      style: TextStyle(color: Colors.grey[700]),
                                    ),
                                    Text(
                                      'Topics: ${q.topics}',
                                      style: TextStyle(color: Colors.grey[700]),
                                    ),
                                  ],
                                ),
                                trailing: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) => CodingScreen(question: q),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.code),
                                  label: const Text("Start"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          const VerticalDivider(width: 10, color: Colors.grey),

          // Right Column — Contests
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "🏆 Upcoming Contests",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: FutureBuilder<List<Contest>>(
                      future: _futureContests,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text('Error: ${snapshot.error}'),
                          );
                        }

                        final contests = snapshot.data ?? [];

                        if (contests.isEmpty) {
                          return const Center(
                            child: Text("No contests found."),
                          );
                        }

                        return ListView.builder(
                          itemCount: contests.length,
                          itemBuilder: (context, index) {
                            final contest = contests[index];
                            return Card(
                              elevation: 3,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => ContestDetailScreen(
                                            contestId: contest.id,
                                          ),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              contest.title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              'Duration: ${contest.duration} mins',
                                            ),
                                            const SizedBox(height: 6),
                                            ContestClock(
                                              startTime: contest.startTime,
                                              duration: contest.duration,
                                            ),
                                            const SizedBox(height: 6),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          color: Colors.blueGrey.shade50,
                                          border: Border.all(
                                            color: Colors.black,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            contest.startTime.isAfter(
                                                  DateTime.now(),
                                                )
                                                ? "⏳ Starts soon"
                                                : contest.startTime
                                                    .add(
                                                      Duration(
                                                        minutes:
                                                            contest.duration,
                                                      ),
                                                    )
                                                    .isBefore(DateTime.now())
                                                ? "❌ Ended"
                                                : "✅ Live now",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color:
                                                  contest.startTime.isAfter(
                                                        DateTime.now(),
                                                      )
                                                      ? Colors.amber
                                                      : contest.startTime
                                                          .add(
                                                            Duration(
                                                              minutes:
                                                                  contest
                                                                      .duration,
                                                            ),
                                                          )
                                                          .isBefore(
                                                            DateTime.now(),
                                                          )
                                                      ? Colors.red
                                                      : Colors.green,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
