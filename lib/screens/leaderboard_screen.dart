import 'package:flutter/material.dart';
import 'package:quizapp/main.dart';
import 'package:quizapp/models/scores.dart';
import 'package:quizapp/widgets/gradientcircle.dart';

List<Scores> scores = [
  Scores(
    place: 1,
    name: "Joana",
    points: 430,
    picture: "assets/images/users/image1.jpg",
  ),
  Scores(
    place: 2,
    name: "Mia",
    points: 410,
    picture: "assets/images/users/image2.jpg",
  ),
  Scores(
    place: 3,
    name: "Jack",
    points: 390,
    picture: "assets/images/users/image3.jpg",
  ),
  Scores(
    place: 4,
    name: "Moni",
    points: 223,
    picture: "assets/images/users/image4.jpg",
  ),
  Scores(
    place: 5,
    name: "Esha",
    points: 160,
    picture: "assets/images/users/image5.jpg",
  ),
  Scores(
    place: 6,
    name: "Kaosar",
    points: 140,
    picture: "assets/images/users/image6.jpg",
  ),
  Scores(
    place: 7,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 8,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 9,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 10,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 11,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 12,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 13,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 14,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 15,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 16,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 17,
    name: "Sam",
    points: 130,
    picture: "assets/images/users/image7.jpg",
  ),
  Scores(
    place: 18,
    name: "Lisa",
    points: 110,
    picture: "assets/images/users/image18.jpg",
  ),
];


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
      alignment: Alignment.center,
      decoration: isSelected
          ? BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFDA8BD9), Color(0xFFF3BD6B)],
              ),
            )
          : BoxDecoration(color: const Color.fromRGBO(255, 255, 255, 0.5)),
      child: Text(
        text,
        style: isSelected
            ? TextStyle(color: Colors.white)
            : TextStyle(color: Colors.black),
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
                            "assets/images/users/image0.jpg",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsetsGeometry.all(5)),
                SegmentedButton<Calendar>(
                  style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.all(0)),
                  ),
                  showSelectedIcon: false,
                  segments: <ButtonSegment<Calendar>>[
                    ButtonSegment(
                      value: Calendar.day,
                      label: _buildSegmentLabel(
                        text: "Day",
                        isSelected: _selected == Calendar.day,
                      ),
                    ),
                    ButtonSegment(
                      value: Calendar.month,
                      label: _buildSegmentLabel(
                        text: "Month",
                        isSelected: _selected == Calendar.month,
                      ),
                    ),
                    ButtonSegment(
                      value: Calendar.year,
                      label: _buildSegmentLabel(
                        text: "Year",
                        isSelected: _selected == Calendar.year,
                      ),
                    ),
                  ],
                  selected: <Calendar>{_selected},
                  onSelectionChanged: (Set<Calendar> newSelection) {
                    setState(() {
                      _selected = newSelection.first;
                    });
                  },
                ),
                Padding(padding: EdgeInsetsGeometry.all(30)),
                Row(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TopThreePlaces(place: 2, height: 140, points: 410),
                    TopThreePlaces(place: 1, height: 200, points: 430),
                    TopThreePlaces(place: 3, height: 100, points: 390),
                  ],
                ),
                Container(
                  width: double.maxFinite,
                  height: 362,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    gradient: LinearGradient(
                      colors: [Color(0xFFDA8BD9), Color(0xFFF3BD6B)],
                    ),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemExtent: 70,
                          itemCount: scores.length - 4,
                          itemBuilder: (context, index) =>
                              LeaderboardRow(index: index),
                        ),
                      ),
                      Divider(color: const Color.fromRGBO(255, 255, 255, 0.5)),
                      Container(
                        height: 65,
                        // alignment: Alignment.center,
                        child: LeaderboardRow(index: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LeaderboardRow extends StatelessWidget {
  int index;
  LeaderboardRow({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(width: 45),
        SizedBox(
          width: 40,
          child: Text(
            index + 3 < 9
                ? '0${scores[index + 3].place}'
                : '${scores[index + 3].place}',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
          ),
        ),
        SizedBox(width: 10),
        CircleAvatar(
          backgroundImage: Image.asset(scores[index + 3].picture).image,
        ),
        SizedBox(width: 30),
        Expanded(
          child: Text(
            scores[index + 3].name,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(width: 80),
        SizedBox(
          width: 60,
          child: Container(
            alignment: Alignment.center,
            height: 26,
            width: 60,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color(0xFFFBECFF),
            ),
            child: Text(
              "${scores[index + 3].points}pt",
              style: TextStyle(
                color: Color(0xFF2B262D),
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        SizedBox(width: 30),
      ],
    );
  }
}

class TopThreePlaces extends StatelessWidget {
  double height;
  int place;
  int points;
  TopThreePlaces({
    super.key,
    required this.height,
    required this.place,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(child: Icon(Icons.person)),
        Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 5)),
        Container(
          height: height,
          width: 68,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(5),
              topRight: Radius.circular(5),
            ),
            color: Color.fromRGBO(223, 131, 191, 0.5),
            border: BoxBorder.all(color: Color(0xFFDF83BF)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "$place",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              // Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 2)),
              Text(
                "$points pt",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
