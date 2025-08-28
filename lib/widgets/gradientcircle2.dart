import 'package:flutter/material.dart';

class GradientCircle2 extends StatelessWidget {
  double width;
  double height;
  Alignment begin;
  Alignment end;
  GradientCircle2({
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
            Color(0xFFF3BD6B),
            Color(0xFFDA8BD9),
          ],
          begin: begin,
          end: end,
        ),
        shape: BoxShape.circle,
      ),
    );
  }
}
