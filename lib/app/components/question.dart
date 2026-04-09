import 'package:flutter/material.dart';

class Question extends StatelessWidget {
  final String question;

  const Question({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsetsGeometry.directional(
          start: 0,
          end: 0,
          top: 10,
          bottom: 10,
        ),
        child: Text(
          question,
          style: TextStyle(fontSize: 30, fontWeight: FontWeight(600)),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
