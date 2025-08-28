import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/main.dart';

class AuthService {
  Dio dio = Dio();
  late Response response;
  String baseUrl = "https://dummyjson.com/auth/login";

  Map<String, String> emailToUsername = {"emily@gmail.com": "emilys"};
  Future<bool?> login(String email, String password) async {
    try {
      String? username = emailToUsername[email];
      if (username == null || password != "emilyspass") {
        return null;
      }
      response = await dio.post(
        baseUrl,
        data: {"username": username, "password": password},
      );
      tokenStorage.setString("token", response.data['accessToken']);
      return true;
      // print(response.data);
    } catch (e) {
      print(e);
      return false;
    }
  }
}
