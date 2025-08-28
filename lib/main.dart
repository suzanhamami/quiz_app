import 'package:flutter/material.dart';
import 'package:quizapp/models/question.dart';
import 'package:quizapp/screens/leaderboard_screen.dart';
import 'package:quizapp/screens/login_screen.dart';
import 'package:quizapp/screens/quiz_screen.dart';
import 'package:quizapp/screens/score_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences tokenStorage;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tokenStorage = await SharedPreferences.getInstance();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'DMSans'),
      home: tokenStorage.getString("token")==null ? LoginScreen() : QuizScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
