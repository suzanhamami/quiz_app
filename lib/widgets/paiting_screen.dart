import 'package:flutter/material.dart';

class PaitingScreen extends StatelessWidget {
  PaitingScreen({super.key, req, required this.child});
  Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: child,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          // center: Alignment.center,
          // focal: Alignment.topCenter,
          // focalRadius: 1,
          // radius: 0.4,
          colors: [
            Color.fromRGBO(243, 189, 107, 0.85),
            Color.fromRGBO(141, 55, 111, 1),
          ],
        ),
      ),
    );
  }
}
