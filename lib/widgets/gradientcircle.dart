import 'package:flutter/material.dart';

class GradientCircle extends StatelessWidget {
  double width;
  double height;
  Alignment begin;
  Alignment end;
  GradientCircle({
    super.key,
    required this.begin,
    required this.end,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            //lose opacity and add a blend layer later
            Color.fromRGBO(232, 192, 130, 0.5),
            Color.fromRGBO(206, 112, 211, 0.5),
          ],
          begin: begin,
          end: end,
        ),
        shape: BoxShape.circle,
      ),
    );
  }
}
