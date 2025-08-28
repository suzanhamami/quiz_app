import 'package:flutter/material.dart';
import 'package:quizapp/screens/quiz_screen.dart';
import 'package:quizapp/services/authservice.dart';
import 'package:quizapp/widgets/gradientcircle.dart';
import 'package:quizapp/widgets/gradientcircle2.dart';

AuthService authService = AuthService();

class LoginScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            left: 280,
            top: 685,
            child: GradientCircle2(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              width: 125,
              height: 125,
            ),
          ),
          Positioned(
            left: -90,
            top: -91,
            child: Transform.scale(
              scaleY: 0.95,
              child: GradientCircle2(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                width: 450,
                height: 380,
              ),
            ),
          ),
          Column(
            // mainAxisSize: MainAxisSize.max,
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.center,
                height: 258,
                width: 258,
                decoration: BoxDecoration(
                  border: Border.all(width: 2, color: Color(0xFFA05674)),
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  "LOGIN",
                  style: TextStyle(
                    color: Color(0xFF914576),
                    fontFamily: "Inter",
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 500,
                child: ListView(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  // itemExtent: 90,
                  children: [
                    SizedBox(height: 90),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      child: TextField(
                        controller: email,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 20),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color: Color(0xFF914576),
                              width: 2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color: Color(0xFF914576),
                              width: 2,
                            ),
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 20, right: 10),
                            child: Icon(Icons.email, color: Color(0xFF914576)),
                          ),
                          hintText: "user@gmail.com",
                          hintStyle: TextStyle(
                            color: Color(0xFF914576),
                            fontFamily: "Inter",
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      child: TextField(
                        controller: password,
                        obscureText: true,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 20),
                          enabledBorder: OutlineInputBorder(
                            gapPadding: 30,
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color: Color(0xFF914576),
                              width: 2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                              color: Color(0xFF914576),
                              width: 2,
                            ),
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 20, right: 10),
                            child: Icon(Icons.lock, color: Color(0xFF914576)),
                          ),
                          hintText: "Password",
                          hintStyle: TextStyle(
                            color: Color(0xFF914576),
                            fontFamily: "Inter",
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      child: InkWell(
                        onTap: () async {
                          bool? status = await authService.login(
                            email.text,
                            password.text,
                          );
                          if (status == true) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => QuizScreen(),
                              ),
                            );
                          } else if (status == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Invalid user credentials, please retry"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                          else{
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("An error occured fetching the data, try again later"),
                                backgroundColor: Colors.grey,
                              ),
                            );
                          }
                        },
                        child: Container(
                          height: 58,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFDA8BD9), Color(0xFFF3BD6B)],
                            ),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            "LOGIN",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: "Inter",
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            left: -10,
            top: -7,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    //lose opacity and add a blend layer later
                    Color(0xFFE8C082),
                    Color(0xFFCE70D3),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 40,
            top: 132,
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    //lose opacity and add a blend layer later
                    Color(0xFFE8C082),
                    Color(0xFF914576),
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 250,
            top: 35,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    //lose opacity and add a blend layer later
                    Color(0xFFE8C082),
                    Color(0xFFB76C92),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
