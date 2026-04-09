import 'package:flutter/material.dart';
import 'package:projeto_perguntas/app/components/button.dart';
import 'package:projeto_perguntas/app/components/question.dart';
import 'package:projeto_perguntas/app/components/questionario.dart';

class PerguntaAppState extends State<PerguntaApp> {
  int perguntaSelecionada = 0;
  bool showFinal = false;

  final List<Map<String, Object>> perguntas = const [
    {
      "texto": "What is your favorite color?",
      "resposta": [
        {"texto": "Green", "nota": 10},
        {"texto": "Blue", "nota": 6},
        {"texto": "Yellow", "nota": 4},
        {"texto": "Pink", "nota": 10},
      ],
    },
    {
      "texto": "What is your favorite animal?",
      "resposta": [
        {"texto": "Dromedary", "nota": 10},
        {"texto": "Platypus", "nota": 10},
        {"texto": "Dodo", "nota": 10},
        {"texto": "Monkey", "nota": 7},
      ],
    },
    {
      "texto": "What is your favorite music genre?",
      "resposta": [
        {"texto": "Grunge", "nota": 10},
        {"texto": "City pop", "nota": 10},
        {"texto": "Trap", "nota": 0},
        {"texto": "Country", "nota": 3},
      ],
    },
    {
      "texto": "What is your favorite programming language?",
      "resposta": [
        {"texto": "C#", "nota": 9},
        {"texto": "Python", "nota": 2},
        {"texto": "Javascript", "nota": 7},
        {"texto": "PHP", "nota": 8},
      ],
    },
  ];

  int score = 0;

  void responder(int answerScore) {
    setState(() {
      if (perguntaSelecionada < perguntas.length - 1) {
        score += answerScore;
        perguntaSelecionada++;
      } else {
        score += answerScore;
        showFinal = true;
        perguntaSelecionada = perguntas.length - 1;
      }
    });
  }

  void reset() {
    setState(() {
      perguntaSelecionada = 0;
      showFinal = false;
      score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, Object>> respostas = perguntas[perguntaSelecionada]
        .cast()["resposta"];

    List<Widget> resposeButtons = respostas
        .map(
          (resp) => AppButton(
            label: resp["texto"].toString(),
            onPressed: () => responder(int.parse(resp["nota"].toString())),
            backgroundColor: Colors.green,
          ),
        )
        .toList();

    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: showFinal
              ? Center(
                  child: Column(
                    children: [
                      Center(
                        child: Column(
                          children: [
                            Question(question: "Congratulations!"),
                            Text("Score: $score"),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.directional(
                          start: 10,
                          end: 10,
                        ),
                        child: AppButton(
                          label: "Back to start",
                          onPressed: reset,
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                )
              : Questionario(
                  perguntaSelecionada: perguntaSelecionada,
                  perguntas: perguntas,
                  resposeButtons: resposeButtons,
                ),
        ),
      ),
    );
  }
}

class PerguntaApp extends StatefulWidget {
  const PerguntaApp({super.key});

  @override
  PerguntaAppState createState() => PerguntaAppState();
}
