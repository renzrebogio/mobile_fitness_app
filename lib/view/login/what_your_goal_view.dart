import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:trial/common/color_extension.dart';
import 'package:trial/view/login/welcome_view.dart';
import '../../common widget/round_button.dart';

class WhatYourGoalView extends StatefulWidget {
  const WhatYourGoalView({super.key});
  
  @override
  State<WhatYourGoalView> createState() => _WhatYourGoalViewState();
}

class _WhatYourGoalViewState extends State<WhatYourGoalView> {
  CarouselSliderController buttonCarouselController = CarouselSliderController();
  String selectedGoal = "";  // Variable to store selected goal

  List goalArr = [
    {"image": "assets/img/goal_1.png", "title": "Improve Shape", "subtitle": "I have a low amount of body fat \n and need/want to build more \n muscle"},
    {"image": "assets/img/goal_2.png", "title": "Lean & Tone", "subtitle": "I'm skinny fat. \n look thin but have \n no shape. I want to add \n muscle in the right way"},
    {"image": "assets/img/goal_3.png", "title": "Lose a Fat", "subtitle": "I have over 20 lbs to lose . I want to  \n drop all this fat and gain muscle \n mass"},
  ];

  // Function to save the selected goal in Firebase
  void saveGoal() async {
    final user = FirebaseAuth.instance.currentUser;  // Get the current user
    if (user != null) {
      final userRef = FirebaseDatabase.instance.ref().child('users').child('personal information');

      // Save the goal data
      await userRef.update({
        'goal': selectedGoal,  // Update goal field in database
      }).then((_) {
        // Navigate to the next screen (WelcomeView) after saving the goal
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const WelcomeView(),
          ),
        );
      }).catchError((error) {
        // Handle any error
        print("Failed to save goal: $error");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Tcolor.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Carousel Slider with Goals
            Center(
              child: CarouselSlider(
                items: goalArr.map((gObj) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: Tcolor.primaryG,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: EdgeInsets.symmetric(vertical: media.width * 0.1, horizontal: 25),
                  alignment: Alignment.center,
                  child: FittedBox(
                    child: Column(
                      children: [
                        Image.asset(
                          gObj["image"].toString(),
                          width: media.width * 0.5,
                          fit: BoxFit.fitWidth,
                        ),
                        SizedBox(height: media.width * 0.1),
                        Text(
                          gObj["title"].toString(),
                          style: TextStyle(color: Tcolor.white, fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        Container(width: media.width * 0.1, height: 1, color: Tcolor.white),
                        SizedBox(height: media.width * 0.02),
                        Text(
                          gObj["subtitle"].toString(),
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Tcolor.white, fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                )).toList(),
                carouselController: buttonCarouselController,
                options: CarouselOptions(
                  autoPlay: false,
                  enlargeCenterPage: true,
                  viewportFraction: 0.7,
                  aspectRatio: 0.74,
                  initialPage: 0,
                  onPageChanged: (index, reason) {
                    setState(() {
                      selectedGoal = goalArr[index]['title'];  // Set the selected goal based on the carousel index
                    });
                  },
                ),
              ),
            ),
            // Header Text and Confirm Button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              width: media.width,
              child: Column(
                children: [
                  SizedBox(height: media.width * 0.05),
                  Text(
                    "What is your Goal?",
                    style: TextStyle(color: Tcolor.black, fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "It will help us choose the best \n program for you",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Tcolor.gray, fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  SizedBox(height: media.width * 0.05),
                  // Confirm Button
                  RoundButton(
                    title: "Confirm",
                    onPressed: saveGoal,  // Save the selected goal when button is pressed
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
