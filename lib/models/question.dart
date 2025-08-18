// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class QuizModel {
  String question;
  List<Answer> options;
  QuizModel({required this.question, required this.options});
}

class Answer {
  String answer;
  bool isCorrect;
  Answer({required this.answer, required this.isCorrect});
}

class Quiz {
    final String question;
    final List<String> answers;
    final String indexOfCorrect;
    final String id;

    Quiz({
        required this.question,
        required this.answers,
        required this.indexOfCorrect,
        required this.id,
    });

    Quiz copyWith({
        String? question,
        List<String>? answers,
        String? indexOfCorrect,
        String? id,
    }) => 
        Quiz(
            question: question ?? this.question,
            answers: answers ?? this.answers,
            indexOfCorrect: indexOfCorrect ?? this.indexOfCorrect,
            id: id ?? this.id,
        );

    factory Quiz.fromRawJson(String str) => Quiz.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
        question: json["question"],
        answers: List<String>.from(json["answers"].map((x) => x)),
        indexOfCorrect: json["indexOfCorrect"],
        id: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "question": question,
        "answers": List<dynamic>.from(answers.map((x) => x)),
        "indexOfCorrect": indexOfCorrect,
        "id": id,
    };
}
