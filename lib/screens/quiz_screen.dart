import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:quizapp/main.dart';
import 'package:quizapp/models/question.dart';
import 'package:quizapp/screens/score_screen.dart';
import 'package:quizapp/services/quizservice.dart';
import 'package:quizapp/widgets/background.dart';
import 'package:quizapp/widgets/gradientcircle.dart';
import 'package:quizapp/widgets/paiting_screen.dart';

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

class QuizScreen extends StatelessWidget {
  QuizScreen({super.key});

  PageController controller = PageController();

  void isLastQuestion({required int index, required BuildContext context}) {
    if (index == quiz.length - 1) {
      moveToNextPage(context);
    }
  }

  void moveToNextPage(BuildContext context) {
    score = calculateScore();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ScoreScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: controller,
        itemCount: quiz.length,
        itemBuilder: (context, index) => Scaffold(
          body: PaitingScreen(
            child: Stack(
              children: [
                // Background(),
                // Positioned.fill(
                //   child: BackdropFilter(
                //     filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                //     child: Container(color: Colors.transparent),
                //   ),
                // ),
                Positioned(
                  left: -45,
                  top: -50,
                  child: GradientCircle(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    width: 148,
                    height: 148,
                  ),
                ),
                Positioned(
                  left: 240,
                  child: Image.asset("assets/images/Plugin/thunderbolt 1.png"),
                ),
                Positioned(
                  left: 30,
                  top: 590,
                  child: Transform.scale(
                    scale: 1.5,
                    child: Image.asset(
                      "assets/images/Plugin/thunderbolt 1.png",
                    ),
                  ),
                ),
                Positioned(
                  left: 40,
                  top: 150,
                  child: Container(
                    height: 190,
                    width: 290,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [Color(0xFFDA8BD9), Color(0xFFF3BD6B)],
                      ),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                rightAnswersCount < 9
                                    ? '0${rightAnswersCount.toInt()}'
                                    : '${rightAnswersCount.toInt()}',
                                style: TextStyle(
                                  color: Color(0xFF1F8435),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsGeometry.symmetric(
                                  horizontal: 4,
                                ),
                              ),
                              SizedBox(
                                height: 8,
                                width: 40,
                                child: LinearProgressIndicator(
                                  backgroundColor: Color.fromRGBO(0, 0, 0, 0.1),
                                  color: Color(0xFF1F8435),
                                  // valueColor: AlwaysStoppedAnimation<Color>(
                                  //   Color(0xFF1F8435),
                                  // ),
                                  value: rightAnswersCount / quiz.length,
                                  // minHeight: 8,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsGeometry.symmetric(
                                  horizontal: 56,
                                ),
                              ),
                              Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.rotationY(math.pi),
                                child: SizedBox(
                                  height: 8,
                                  width: 40,
                                  child: LinearProgressIndicator(
                                    backgroundColor: Color.fromRGBO(
                                      0,
                                      0,
                                      0,
                                      0.1,
                                    ),
                                    color: Color(0xFFD05A04),
                                    // valueColor: AlwaysStoppedAnimation<Color>(
                                    //   Color(0xFFD05A04),
                                    // ),
                                    value: wrongAnswersCount / quiz.length,
                                    // minHeight: 8,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsGeometry.symmetric(
                                  horizontal: 4,
                                ),
                              ),

                              Text(
                                wrongAnswersCount < 9
                                    ? '0${wrongAnswersCount.toInt()}'
                                    : '${wrongAnswersCount.toInt()}',
                                style: TextStyle(
                                  color: Color(0xFFD05A04),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Padding(padding: EdgeInsetsGeometry.all()),
                        Text(
                          "Question ${index + 1}/${quiz.length}",
                          style: TextStyle(
                            color: Color(0xFFA42FC1),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Padding(padding: EdgeInsetsGeometry.all(20)),
                        Text(
                          quiz[index].question,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 150,
                  top: 110,
                  child: Container(
                    height: 67,
                    width: 67,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFDA88D9), Color(0xFFF3BD6B)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF8D376F),
                      ),
                      padding: EdgeInsets.all(8),
                      strokeWidth: 4,
                      value: index / quiz.length,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment(0, 0.8),
                  child: Container(
                    height: 400,
                    child: ListView.builder(
                      padding: EdgeInsets.all(55),
                      itemCount: quiz[index].options.length,
                      itemBuilder: (context, ind) => InkWell(
                        onTap: () {
                          if (quiz[index].options[ind].isCorrect) {
                            rightAnswersCount++;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.green,
                                content: Text("Yayyyyyyyy ! 😊"),
                                duration: Duration(seconds: 3),
                              ),
                            );
                          } else {
                            wrongAnswersCount++;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.red,
                                content: Text("Sorry You Screwed Up !"),
                                duration: Duration(seconds: 6),
                              ),
                            );
                            solutions.add(
                              QuizModel(
                                question: quiz[index].question,
                                options: quiz[index].options
                                    .where(
                                      (element) => element.isCorrect == true,
                                    )
                                    .toList(),
                              ),
                            );
                          }
                          controller.nextPage(
                            duration: Duration(seconds: 2),
                            curve: Curves.bounceOut,
                          );
                          isLastQuestion(index: index, context: context);
                        },
                        child: Container(
                          padding: EdgeInsets.only(left: 22),
                          alignment: Alignment.centerLeft,
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.white,
                          ),
                          margin: EdgeInsets.all(10),
                          child: Text(
                            quiz[index].options[ind].answer,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
