import 'package:flutter/material.dart';

class ElevatedButtonWidget extends StatelessWidget {
  final String inputText;
  final Future<void> Function() func;
  const ElevatedButtonWidget({super.key, required this.inputText, required this.func});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: func, child: Text(inputText));
  }
}

class TextButtonWidget extends StatelessWidget {
  final String inputText;
  final Future<void> Function() func;
  const TextButtonWidget({super.key, required this.inputText, required this.func});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: func, child: Text(inputText));
  }
}