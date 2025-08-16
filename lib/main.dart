import 'package:flutter/material.dart';
import 'package:quizapp/models/question.dart';
import 'package:quizapp/screens/leaderboard_screen.dart';
import 'package:quizapp/screens/quiz_screen.dart';
import 'package:quizapp/screens/score_screen.dart';
import 'package:quizapp/widgets/background.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'DMSans'),
      home: LeaderboardScreen(),
    );
  }
}

List<QuizModel> quiz = [
  QuizModel(
    question: "What is Your favorite Color ?",
    options: [
      Answer(answer: "Red", isCorrect: true),
      Answer(answer: "Blue", isCorrect: true),
      Answer(answer: "Green", isCorrect: false),
      Answer(answer: "Yellow", isCorrect: false),
    ],
  ),
  QuizModel(
    question: "What is Your favorite Animal ?",
    options: [
      Answer(answer: "Dog", isCorrect: false),
      Answer(answer: "Cat", isCorrect: false),
      Answer(answer: "Bird", isCorrect: true),
      Answer(answer: "Fish", isCorrect: false),
    ],
  ),
  QuizModel(
    question: "What is Your favorite Brand ?",
    options: [
      Answer(answer: "Apple", isCorrect: true),
      Answer(answer: "Samsung", isCorrect: true),
      Answer(answer: "Bird", isCorrect: false),
      Answer(answer: "Fish", isCorrect: false),
    ],
  ),
  QuizModel(
    question: "What is Your favorite Brand ?",
    options: [
      Answer(answer: "Apple", isCorrect: true),
      Answer(answer: "Samsung", isCorrect: true),
      Answer(answer: "Bird", isCorrect: false),
      Answer(answer: "Fish", isCorrect: false),
    ],
  ),
];
List<QuizModel> solutions = [];
double rightAnswersCount = 0;
double wrongAnswersCount = 0;
double score = 0;
double calculateScore() {
  return rightAnswersCount / quiz.length;
}

// class ScorePage extends StatelessWidget {
//   const ScorePage({super.key});

  

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Your score is: $rightAnswersCount "),
//           ListView.builder(
//             shrinkWrap: true,
//             itemCount: solutions.length,
//             itemBuilder: (context, index) => ListTile(
//               title: Text(solutions[index].question),
//               subtitle: Text(answersToString(index).toString()),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
