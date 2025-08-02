class Result {
  final int id;
  final int score;
  final DateTime submittedAt;
  final String name;
  final String email;

  Result({
    required this.id,
    required this.score,
    required this.submittedAt,
    required this.name,
    required this.email,
  });

  // ✅ Add this factory constructor
  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json['id'],
      score: json['score'],
      submittedAt: DateTime.parse(json['submittedAt']),
      name: json['name'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'score': score,
      'submittedAt': submittedAt.toIso8601String(),
      'name': name,
      'email': email,
    };
  }
}
