import 'package:flutter/material.dart';
import 'package:testbench/screens/coding_screen_util.dart';
import '../model/question.dart';
import '../services/api_service.dart';

class CodingScreen extends StatefulWidget {
  final Question question;

  const CodingScreen({super.key, required this.question});

  @override
  State<CodingScreen> createState() => _CodingScreenState();
}

class _CodingScreenState extends State<CodingScreen> {
  Question get question => widget.question;
  late TextEditingController codeController;
  final int _languageId = 62; // Java
  String result = '';
  bool isSubmitting = false;

  @override
  void initState() {
    super.initState();
    codeController = TextEditingController(
      text: widget.question.solutionTemplate,
    );
  }

  Future<void> handleSubmit() async {
    setState(() => isSubmitting = true);
    final res = await ApiService.submitCode(
      sourceCode: codeController.text,
      languageId: _languageId,
      questionId: widget.question.id,
    );
    setState(() {
      result = res.toString();
      isSubmitting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CodingScreenUtil(
        result: result,
        question: question,
        codeController: codeController,
        isSubmitting: isSubmitting,
        handleSubmit: handleSubmit,
      ),
    );
  }
}
