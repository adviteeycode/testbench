import 'package:testbench/model/question.dart';

class Contest {
  final int id;
  final String title;
  final int duration; // in seconds

  final DateTime startTime;

  List<int> questionIds;

  List<Question> questions;

  Contest({
    this.questionIds = const [],
    this.questions = const [],
    required this.id,
    required this.title,
    required this.duration,
    required this.startTime,
  });

  factory Contest.fromJson(Map<String, dynamic> json) {
  return Contest(
    id: json['id'],
    title: json['title'],
    duration: json['duration'],
    startTime: DateTime.parse(json['startTime']),
    questions: (json['questions'] as List<dynamic>?)
        ?.map((e) => Question.fromJson(e))
        .toList() ?? [],
    questionIds: List<int>.from(json['questionIds'] ?? []),
  );
}

}
