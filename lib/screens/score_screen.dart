import 'package:flutter/material.dart';
import 'package:quizapp/main.dart';
import 'package:quizapp/screens/leaderboard_screen.dart';
import 'package:quizapp/screens/quiz_screen.dart';
import 'package:quizapp/widgets/gradientcircle.dart';
import 'package:quizapp/widgets/solutions_sheet.dart';
import 'package:share_plus/share_plus.dart';

class ScoreScreen extends StatefulWidget {
  const ScoreScreen({super.key});

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Color.fromRGBO(243, 189, 107, 0.85),
              Color.fromRGBO(141, 55, 111, 1),
            ],
            radius: 0.37,
          ),
        ),

        child: Stack(
          children: [
            Positioned(
              left: -10,
              top: -10,
              child: Column(
                children: [
                  GradientCircle(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    width: 110,
                    height: 110,
                  ),
                  Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 70)),
                  GradientCircle(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    width: 57,
                    height: 57,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 260,
              top: 35,
              child: GradientCircle(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                width: 79,
                height: 79,
              ),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, top: 20),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                            
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: Color(0xFFF3BD6B),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(padding: EdgeInsetsGeometry.all(15)),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(255, 255, 255, 0.2),
                      ),
                      width: 185,
                      height: 185,
                      child: Container(
                        margin: EdgeInsets.all(16),
                        padding: EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color.fromRGBO(255, 255, 255, 0.3),
                        ),
                        alignment: Alignment.center,
                        child: Transform.rotate(
                          angle: 0.03,
                          child: Container(
                            // padding: EdgeInsets.only(top: ),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFFFFFFF),
                            ),
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: 125,
                              height: 125,
                              // margin: EdgeInsets.only(top: 20),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFFFFFFF),
                                image: DecorationImage(
                                  image: Image.asset(
                                    "assets/images/Plugin/thunderbolt 1.png",
                                  ).image,
                                  // fit: BoxFit.none,
                                ),
                              ),
                              child: Transform.rotate(
                                angle: -0.03,
                                child: Text(
                                  " Your Score \n \t\t\t\t\t\t ${(score * 100).toInt()}",
                                  style: TextStyle(
                                    color: Color(0xFF8D376F),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Galindo',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 45),
                    width: 305,
                    height: 159,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [Color(0xFFDA8BD9), Color(0xFFF3BD6B)],
                      ),
                    ),
                    child: GridView(
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.only(top: 20),
                      // shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 60,
                        crossAxisSpacing: 10,
                      ),
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                "● 100%",
                                style: TextStyle(
                                  color: Color(0xFF8D376F),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                "Completion",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                               "● ${quiz.length}",
                                style: TextStyle(
                                  color: Color(0xFF8D376F),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                "Total Questions",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                rightAnswersCount < 9
                                    ? '● 0${rightAnswersCount.toInt()}'
                                    : '● ${rightAnswersCount.toInt()}',
                                style: TextStyle(
                                  color: Color(0xFF1F8435),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                "Right",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                wrongAnswersCount < 9
                                    ? '● 0${wrongAnswersCount.toInt()}'
                                    : '● ${wrongAnswersCount.toInt()}',
                                style: TextStyle(
                                  color: Color(0xFFFA3939),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                "Wrong",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 300,
                    child: GridView(
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                      ),
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF5C1142),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  rightAnswersCount = 0;
                                  wrongAnswersCount = 0;

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => QuizScreen(),
                                    ),
                                  );
                                },
                                icon: Icon(Icons.replay),
                                color: Colors.white,
                              ),
                            ),
                            Padding(padding: EdgeInsetsGeometry.only(top: 7)),
                            Text(
                              "Play Again",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFF3BD6B),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  showModalBottomSheet(
                                    backgroundColor: Colors.transparent,
                                    isScrollControlled: true,
                                    constraints: BoxConstraints(
                                      maxHeight: MediaQuery.of(
                                        context,
                                      ).size.height,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(30),
                                      ),
                                    ),

                                    context: context,
                                    builder: (context) {
                                      return DraggableScrollableSheet(
                                        expand: false,
                                        initialChildSize: 0.25,
                                        minChildSize: 0.25,
                                        maxChildSize: 1.0,
                                        builder: (context, scrollController) =>
                                            SolutionsSheet(
                                              scrollController:
                                                  scrollController,
                                            ),
                                      );
                                    },
                                  );
                                },
                                icon: Icon(Icons.visibility),
                                color: Colors.white,
                              ),
                            ),
                            Padding(padding: EdgeInsetsGeometry.only(top: 7)),
                            Text(
                              "Review Answer",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFDA8BD9),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  SharePlus.instance.share(
                                    ShareParams(
                                      text: """
                                                      I Install Quiz Flutter App , it is very interteing app
                                                      And I Get a Score About {Score}
                                                  
                                                  
                                                      please install the app and try it with me 
                                                      """,
                                    ),
                                  );
                                },
                                icon: Icon(Icons.share),
                                color: Colors.white,
                              ),
                            ),
                            Padding(padding: EdgeInsetsGeometry.only(top: 7)),
                            Text(
                              "Share Score",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFFFAE32),
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.picture_as_pdf),
                                color: Colors.white,
                              ),
                            ),
                            Padding(padding: EdgeInsetsGeometry.only(top: 7)),
                            Text(
                              "Generate PDF",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFFF7EFD),
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.home),
                                color: Colors.white,
                              ),
                            ),
                            Padding(padding: EdgeInsetsGeometry.only(top: 7)),
                            Text(
                              "Home",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF9F80A7),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LeaderboardScreen(),
                                    ),
                                  );
                                },
                                icon: Icon(Icons.leaderboard),
                                color: Colors.white,
                              ),
                            ),
                            Padding(padding: EdgeInsetsGeometry.only(top: 7)),
                            Text(
                              "Leaderboard",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
