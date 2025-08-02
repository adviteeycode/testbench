class Question {
  final int id;
  final String title;
  final String explaination;
  final String topics;
  final String difficulty;
  final String solutionTemplate;
  final String constraints;
  final String exampleInput1;
  final String exampleOutput1;
  final String exampleInput2;
  final String exampleOutput2;
  final String exampleInput3;
  final String exampleOutput3;

  Question({
    required this.id,
    required this.title,
    required this.explaination,
    required this.topics,
    required this.difficulty,
    required this.solutionTemplate,
    required this.constraints,
    required this.exampleInput1,
    required this.exampleOutput1,
    required this.exampleInput2,
    required this.exampleOutput2,
    required this.exampleInput3,
    required this.exampleOutput3,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      title: json['title'],
      explaination: json['explaination'],
      topics: json['topics'],
      difficulty: json['difficulty'],
      solutionTemplate: json['solutionTemplate'],
      constraints: json['constraints'],
      exampleInput1: json['exampleInput1'],
      exampleOutput1: json['exampleOutput1'],
      exampleInput2: json['exampleInput2'],
      exampleOutput2: json['exampleOutput2'],
      exampleInput3: json['exampleInput3'],
      exampleOutput3: json['exampleOutput3'],
    );
  }
}
