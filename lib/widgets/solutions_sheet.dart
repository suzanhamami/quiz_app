import 'package:flutter/material.dart';
import 'package:quizapp/main.dart';
import 'package:quizapp/screens/quiz_screen.dart';

class SolutionsSheet extends StatelessWidget {
  ScrollController scrollController;
  SolutionsSheet({super.key, required this.scrollController});

  // String answersToString(int index) {
  //   List<String> answers = [];
  //   String listOfAnswers = "";
  //   for (int i = 0; i < solutions[index].answers.length; i++) {
  //     var element = solutions[index].answers[i];
  //     answers.add(element);
  //     if (i == solutions[index].answers.length - 1) {
  //       listOfAnswers += element+ ".";
  //     } else {
  //       listOfAnswers += element + ", ";
  //     }
  //   }

  //   return listOfAnswers;
  // }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFDA8BD9), Color(0xFFF3BD6B)],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: ListView(
        controller: scrollController,
        children: [
          Text(
            "Questions you got wrong:",
            style: TextStyle(
              color: Color(0xFF8D376F),
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
            textAlign: TextAlign.center,
          ),
          ...List.generate(
            solutions.length,
            (index) => ListTile(
              title: Text(
                "${index + 1}. ${solutions[index].question}",
                style: TextStyle(
                  color: Color(0xFF8D376F),
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text(solutions[index].correctAnswer),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
