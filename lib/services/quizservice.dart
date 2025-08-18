import 'package:dio/dio.dart';
import 'package:quizapp/models/question.dart';

class QuizService {
  Dio dio = Dio();
  late Response response;
  String baseUrl = "https://682b3419d29df7a95be27be0.mockapi.io/quiz";
  Future<Quiz> getQuiz() async {
    response = await dio.get("$baseUrl/1");
    Quiz quiz = Quiz.fromJson(response.data);
    return quiz;
  }

  Future<List<Quiz>> getQuizes() async {
    response = await dio.get(baseUrl);
    List<Quiz> quizes = [];
    for (var i = 0; i < response.data.length; i++) {
      Quiz quiz = Quiz.fromJson(response.data[i]);
      quizes.add(quiz);
    }
    return quizes;
  }
}
