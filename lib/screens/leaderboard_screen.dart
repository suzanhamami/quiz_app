import 'package:flutter/material.dart';
import 'package:quizapp/widgets/gradientcircle.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

enum Calendar { day, month, year }

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  Calendar _selected = Calendar.month;

  Widget _buildSegmentLabel({required String text, required bool isSelected}) {
    return Container(
      decoration: isSelected
          ? BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFDA8BD9), Color(0xFFF3BD6B)],
              ),
              borderRadius: BorderRadius.circular(18),
            )
          : BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
      child: Text(
        text,
        style: isSelected
            ? TextStyle(color: Colors.black)
            : TextStyle(color: Colors.white),
      ),
    );
  }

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
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 5,
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: -45,
              top: -50,
              child: GradientCircle(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                width: 148,
                height: 148,
              ),
            ),
            Positioned(
              left: 240,
              child: Image.asset("assets/images/Plugin/thunderbolt 1.png"),
            ),
            Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20, top: 20),
                      child: Container(
                        // width: 33,
                        // height: 33,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color.fromRGBO(185, 129, 148, 0.12),
                        ),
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
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 28, top: 20),
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: Color.fromRGBO(255, 255, 255, 0.44),
                        child: CircleAvatar(
                          radius: 22,
                          backgroundImage: AssetImage(
                            "assets/images/image1.jpg",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsetsGeometry.all(5)),
                SegmentedButton<Calendar>(
                  showSelectedIcon: false,
                  segments:  <ButtonSegment<Calendar>>[
                    ButtonSegment(value: Calendar.day, label: _buildSegmentLabel(text: "Day", isSelected: _selected==Calendar.day)),
                    ButtonSegment(value: Calendar.month, label: _buildSegmentLabel(text: "Month", isSelected: _selected==Calendar.month)),
                    ButtonSegment(value: Calendar.year, label: _buildSegmentLabel(text: "Year", isSelected: _selected==Calendar.year)),
                  ],
                  selected: <Calendar>{_selected},
                  onSelectionChanged: (Set<Calendar> newSelection) {
                    setState(() {
                      _selected = newSelection.first;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
