import 'package:flutter/material.dart';
import 'package:projeto_perguntas/app/components/button.dart';
import 'package:projeto_perguntas/app/components/question.dart';

class Finish extends StatelessWidget {
  final int score;
  final VoidCallback reset;

  const Finish({super.key, required this.score, required this.reset});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Center(
            child: Column(
              children: [
                Question(
                  question: score < 30 ? "Oh boy..." : "Congratulations!",
                ),
                Text("Score: $score"),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.directional(start: 10, end: 10),
            child: AppButton(
              label: "Back to start",
              onPressed: reset,
              backgroundColor: score < 30 ? Colors.red : Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
