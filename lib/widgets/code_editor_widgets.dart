import 'package:flutter/material.dart';
import 'package:code_text_field/code_text_field.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:highlight/languages/java.dart';

class CodeEditorWidget extends StatefulWidget {
  final TextEditingController controller;

  const CodeEditorWidget({super.key, required this.controller});

  @override
  State<CodeEditorWidget> createState() => _CodeEditorWidgetState();
}

class _CodeEditorWidgetState extends State<CodeEditorWidget> {
  late CodeController codeController;

  @override
  void initState() {
    super.initState();
    codeController = CodeController(
      text: widget.controller.text,
      language: java,
    );

    codeController.addListener(() {
      widget.controller.text = codeController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueGrey),
        borderRadius: BorderRadius.circular(8),
      ),

      child: Container(
        color: Colors.blueGrey[900],
        child: SingleChildScrollView(
          child: CodeTheme(
            data: CodeThemeData(styles: monokaiSublimeTheme),
            child: CodeField(
              textStyle: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                letterSpacing: 1,
              ),
              cursorColor: Colors.deepOrangeAccent,
              controller: codeController,
              background: Colors.blueGrey[900],
            ),
          ),
        ),
      ),
    );
  }
}



