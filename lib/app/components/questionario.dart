import 'package:flutter/material.dart';
import 'package:projeto_perguntas/app/components/question.dart';

class Questionario extends StatelessWidget {
  final List<Map<String, Object>> perguntas;
  final int perguntaSelecionada;
  final List<Widget> resposeButtons;

  const Questionario({
    super.key,
    required this.perguntaSelecionada,
    required this.perguntas,
    required this.resposeButtons,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Question(question: perguntas[perguntaSelecionada]["texto"].toString()),
        Padding(
          padding: EdgeInsetsGeometry.directional(start: 10, end: 10),
          child: Column(children: [...resposeButtons]),
        ),
        Text("Pergunta selecionada: $perguntaSelecionada"),
      ],
    );
  }
}
