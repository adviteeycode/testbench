import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:testbench/model/contest.dart';
import 'package:testbench/model/result.dart';

import '../model/question.dart';

class ApiService {
  static String? get apiKey => dotenv.env['API_KEY'];
  static String baseUrl = "https://${apiKey!}.ngrok-free.app";

  static Future<List<Question>> fetchQuestions() async {
    final response = await http.get(Uri.parse("$baseUrl/question/getAll"));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Question.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load questions");
    }
  }

  static Future<String> submitCode({
    required String sourceCode,
    required int languageId,
    required int questionId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/code/submit"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "question_id": questionId,
          "source_code": sourceCode,
          "language_id": languageId,
        }),
      );

      if (jsonDecode(response.body)['status']['id'] == 3) {
        return jsonDecode(response.body)['stdout'];
      } else {
        return jsonDecode(response.body)['status']['description'];
      }
    } catch (e) {
      return "Error: $e";
    }
  }

  static Future<List<Contest>> fetchContests() async {
    final response = await http.get(Uri.parse("$baseUrl/codingContest/getAll"));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      print("this is the response: $data");
      return data.map((e) => Contest.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load contest questions");
    }
  }

  static Future<Contest> fetchContestById(int id) async {
    final response = await http.get(
      Uri.parse("$baseUrl/codingContest/getById/$id"),
    );
    if (response.statusCode == 200) {
      return Contest.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load contest");
    }
  }

  ///////////////////////////////////////////////////////////////////////
  /// CONTEST RESULT
  static Future<String?> submitContestResult({
    required int userId,
    required int contestId,
    required int score,
  }) async {
    final url = Uri.parse('$baseUrl/contestResult/submit');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "userId": userId,
        "contestId": contestId,
        "score": score,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.toString();
    } else {
      return null;
    }
  }

  static Future<List<Result>> getResultOfContestOfAUser(
    int contestId,
    int userId,
  ) async {
    final response = await http.get(
      Uri.parse("$baseUrl/contestResult/user/$userId/contest/$contestId"),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return (jsonData as List).map((item) => Result.fromJson(item)).toList();
    } else {
      throw Exception('Failed to fetch result: ${response.statusCode}');
    }
  }

  static Future<List<Result>> getLeaderBoard(int contestId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/contestResult/leaderboard/$contestId"),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return (jsonData as List).map((item) => Result.fromJson(item)).toList();
    } else {
      throw Exception('Failed to fetch result: ${response.statusCode}');
    }
  }
}
