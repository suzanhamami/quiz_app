// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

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
  }) {
    return Quiz(
      question: question ?? this.question,
      answers: answers ?? this.answers,
      indexOfCorrect: indexOfCorrect ?? this.indexOfCorrect,
      id: id ?? this.id,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'question': question,
      'answers': answers,
      'indexOfCorrect': indexOfCorrect,
      'id': id,
    };
  }

  factory Quiz.fromMap(Map<String, dynamic> map) {
    // List<String> answers1 = [];
    // for (var i = 0; i < map['answers'].length; i++) {
    //   answers1.add(map['answers'][i]);
    // }
    // print()
    return Quiz(
      question: map['question'] as String,
      answers: List.generate(
        map['answers'].length,
        (index) => map['answers'][index],
      ),
      indexOfCorrect: map['indexOfCorrect'] as String,
      id: map['id'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Quiz.fromJson(String source) =>
      Quiz.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Quiz(question: $question, answers: $answers, indexOfCorrect: $indexOfCorrect, id: $id)';
  }

  @override
  bool operator ==(covariant Quiz other) {
    if (identical(this, other)) return true;

    return other.question == question &&
        listEquals(other.answers, answers) &&
        other.indexOfCorrect == indexOfCorrect &&
        other.id == id;
  }

  @override
  int get hashCode {
    return question.hashCode ^
        answers.hashCode ^
        indexOfCorrect.hashCode ^
        id.hashCode;
  }
}

class Solution {
  String question;
  String correctAnswer;
  Solution({
    required this.question,
    required this.correctAnswer,
  });
}
