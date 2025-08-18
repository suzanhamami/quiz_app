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
      home: QuizScreen(),
    );
  }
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
