import 'dart:collection';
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
List<Solution> solutions = [];
double rightAnswersCount = 0;
double wrongAnswersCount = 0;
double score = 0;

class QuizScreen extends StatelessWidget {
  QuizScreen({super.key});
  List<bool> pagetracker = [];
  PageController controller = PageController();
  double calculateScore(AsyncSnapshot<List<Quiz>> snapshot) {
    return getRightAnswersCount() / snapshot.data!.length;
  }

  double getRightAnswersCount() {
    double rightAnswersCount = 0;
    for (var element in pagetracker) {
      if (element) {
        rightAnswersCount++;
      }
      else {
        wrongAnswersCount++;
      }
    }
    return rightAnswersCount;
  }

  void isLastQuestion({
    required int index,
    required BuildContext context,
    required AsyncSnapshot<List<Quiz>> snapshot,
  }) {
    if (index == snapshot.data!.length - 1) {
      moveToNextPage(context, snapshot);
    }
  }

  void moveToNextPage(
    BuildContext context,
    AsyncSnapshot<List<Quiz>> snapshot,
  ) {
    rightAnswersCount = getRightAnswersCount();
    wrongAnswersCount = snapshot.data!.length - getRightAnswersCount();
    score = calculateScore(snapshot);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ScoreScreen()),
    );
  }

  // Background(),
  // Positioned.fill(
  //   child: BackdropFilter(
  //     filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
  //     child: Container(color: Colors.transparent),
  //   ),
  // ),
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: QuizService().getQuizes(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return PageView.builder(
              physics: NeverScrollableScrollPhysics(),
              controller: controller,
              itemCount: snapshot.data!.length,
              onPageChanged: (value) {
                if (controller.page! > value) {
                  pagetracker.removeLast();
                  getRightAnswersCount();
                  print(pagetracker);
                } else {
                  getRightAnswersCount();
                  print(pagetracker);
                }
              },
              itemBuilder: (context, index) => Scaffold(
                body: PaitingScreen(
                  child: Stack(
                    children: [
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
                        child: Image.asset(
                          "assets/images/Plugin/thunderbolt 1.png",
                        ),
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

                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (controller.hasClients && controller.page?.round() == 0)
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 20.0),
                                  child: IconButton(
                                    onPressed: () {
                                      controller.previousPage(
                                        duration: Duration(seconds: 2),
                                        curve: Curves.bounceOut,
                                      );
                                    },
                                    icon: Icon(
                                      Icons.arrow_back,
                                      color: Color(0xFFF3BD6B),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          SizedBox(height: 100),
                          Container(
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
                                        getRightAnswersCount() < 9
                                            ? '0${getRightAnswersCount().toInt()}'
                                            : '${getRightAnswersCount().toInt()}',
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
                                          backgroundColor: Color.fromRGBO(
                                            0,
                                            0,
                                            0,
                                            0.1,
                                          ),
                                          color: Color(0xFF1F8435),
                                          // valueColor: AlwaysStoppedAnimation<Color>(
                                          //   Color(0xFF1F8435),
                                          // ),
                                          value:
                                              getRightAnswersCount() /
                                              snapshot.data!.length,
                                          // minHeight: 8,
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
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
                                            value:
                                                snapshot.data!.length -
                                                    getRightAnswersCount() /
                                                snapshot.data!.length,
                                            // minHeight: 8,
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsGeometry.symmetric(
                                          horizontal: 4,
                                        ),
                                      ),

                                      Text(
                                        (snapshot.data!.length -
                                                    getRightAnswersCount()) <
                                                9
                                            ? '0${(snapshot.data!.length - getRightAnswersCount()).toInt()}'
                                            : '${(snapshot.data!.length - getRightAnswersCount()).toInt()}',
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
                                  "Question ${index + 1}/${snapshot.data!.length}",
                                  style: TextStyle(
                                    color: Color(0xFFA42FC1),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Padding(padding: EdgeInsetsGeometry.all(20)),
                                Text(
                                  snapshot.data![index].question,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(padding: EdgeInsetsGeometry.all(20)),
                          SizedBox(
                            width: double.infinity,
                            height: 400,
                            child: ListView.builder(
                              shrinkWrap: true,
                              padding: EdgeInsets.all(55),
                              itemCount: snapshot.data![index].answers.length,
                              itemBuilder: (context, ind) => InkWell(
                                onTap: () {
                                  if (int.parse(
                                        snapshot.data![index].indexOfCorrect,
                                      ) ==
                                      ind) {
                                    pagetracker.add(true);
                                    // answersCounter();

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        behavior: SnackBarBehavior.floating,
                                        backgroundColor: Colors.green,
                                        content: Text("Yayyyyyyyy ! 😊"),
                                        duration: Duration(seconds: 3),
                                      ),
                                    );
                                  } else {
                                    pagetracker.add(false);
                                    // answersCounter();

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        behavior: SnackBarBehavior.floating,
                                        backgroundColor: Colors.red,
                                        content: Text("Sorry You Screwed Up !"),
                                        duration: Duration(seconds: 6),
                                      ),
                                    );
                                    solutions.add(
                                      Solution(
                                        question:
                                            snapshot.data![index].question,
                                        correctAnswer:
                                            snapshot
                                                .data![index]
                                                .answers[int.parse(
                                              snapshot
                                                  .data![index]
                                                  .indexOfCorrect,
                                            )],
                                      ),
                                    );
                                  }
                                  controller.nextPage(
                                    duration: Duration(seconds: 2),
                                    curve: Curves.bounceOut,
                                  );
                                  isLastQuestion(
                                    index: index,
                                    context: context,
                                    snapshot: snapshot,
                                  );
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
                                    snapshot.data![index].answers[ind],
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
                        ],
                      ),
                      Positioned(
                        //here put them together ina sizedbox and calculate the width according to the shortestside
                        // width: 360* (MediaQuery.of(context).size.width / 380),
                        left: 165 * (MediaQuery.of(context).size.width / 395),
                        top: 125,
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
                            value: index / snapshot.data!.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return Text(snapshot.error.toString());
          } else {
            return PaitingScreen(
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
                    child: Image.asset(
                      "assets/images/Plugin/thunderbolt 1.png",
                    ),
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
                  Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF8D376F),
                      ),
                      padding: EdgeInsets.all(8),
                      strokeWidth: 3,
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
