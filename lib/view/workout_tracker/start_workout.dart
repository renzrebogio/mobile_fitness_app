import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

import '../../common widget/round_button.dart';
import '../../common widget/step_detail_row.dart';
import '../../common/color_extension.dart';
import '../home/finished_workout_view.dart';

class StartWorkout extends StatefulWidget {
  final Map eObj;
  const StartWorkout({super.key, required this.eObj});

  @override
  State<StartWorkout> createState() => _StartWorkoutState();
}

class _StartWorkoutState extends State<StartWorkout> {
  final List<Map> stepArr = [
    {
    "name": "Dynamic Stretching",
    "steps": [
      {"no": "01", "title": "Leg Swings", "detail": "Swing each leg forward and backward to loosen the hip flexors."},
      {"no": "02", "title": "Arm Swings", "detail": "Swing your arms forward and backward to warm up your shoulders."},
      {"no": "03", "title": "Torso Twists", "detail": "Twist your torso from side to side to activate the core."},
      {"no": "04", "title": "Side Lunges", "detail": "Step to the side into a deep lunge to stretch the inner thighs."}
    ]
  },
    {
      "name": "Jumping Jacks",
      "steps": [
        {"no": "01", "title": "Stretch Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Swing Your Legs", "detail": "Swing your legs back and forth to improve flexibility."},
        {"no": "03", "title": "Twist Your Torso", "detail": "Twist your torso to loosen your spine."},
        {"no": "04", "title": "Arm Circles", "detail": "Do arm circles to increase shoulder mobility."},
      ],
    },
    {
    "name": "Skipping",
    "steps": [
      {"no": "01", "title": "Stand Tall", "detail": "Stand with your feet hip-width apart, ready to skip."},
      {"no": "02", "title": "Jump Off The Ground", "detail": "Push through your toes and jump up, alternating legs in each skip."},
      {"no": "03", "title": "Engage Core", "detail": "Keep your core tight as you skip to help with balance."},
      {"no": "04", "title": "Land Softly", "detail": "Land softly on the balls of your feet, absorbing the impact with your legs."}
    ]
  },
  {
    "name": "Push Ups",
    "steps": [
      {"no": "01", "title": "Position Your Hands", "detail": "Place your hands slightly wider than shoulder-width apart on the floor."},
      {"no": "02", "title": "Lower Your Body", "detail": "Bend your elbows to lower your chest toward the ground."},
      {"no": "03", "title": "Push Up", "detail": "Push your body back up, straightening your arms to return to the starting position."},
      {"no": "04", "title": "Maintain Form", "detail": "Keep your body in a straight line from head to heels throughout the movement."}
    ]
  },
  {
    "name": "Chest Press",
    "steps": [
      {"no": "01", "title": "Position Dumbbells", "detail": "Lie on your back with a dumbbell in each hand, arms bent at 90 degrees."},
      {"no": "02", "title": "Press Dumbbells Up", "detail": "Push the dumbbells upwards until your arms are fully extended."},
      {"no": "03", "title": "Lower the Dumbbells", "detail": "Slowly lower the dumbbells back to the starting position, keeping elbows at 90 degrees."},
      {"no": "04", "title": "Engage Core", "detail": "Keep your core tight throughout the movement to support your lower back."}
    ]
  },
  {
    "name": "Chest Flys",
    "steps": [
      {"no": "01", "title": "Set Up", "detail": "Lie on a bench with a dumbbell in each hand, arms extended above your chest."},
      {"no": "02", "title": "Open Your Arms", "detail": "Slowly lower your arms out to the sides, keeping a slight bend in your elbows."},
      {"no": "03", "title": "Bring Arms Together", "detail": "Squeeze your chest to bring your arms back together above your chest."},
      {"no": "04", "title": "Control the Movement", "detail": "Focus on controlling the dumbbells during both the lowering and lifting phases."}
    ]
  },

  {
    "name": "Rest and Drink",
    "steps": [
      {"no": "01", "title": "Pause and Relax", "detail": "Take a moment to catch your breath and relax your muscles."},
      {"no": "02", "title": "Hydrate", "detail": "Drink water to stay hydrated and prepare for your next set."},
      {"no": "03", "title": "Loosen Up", "detail": "Stretch your arms and legs to maintain flexibility and prevent stiffness."},
      {"no": "04", "title": "Re-energize", "detail": "Take deep breaths to re-energize and focus on your next exercise."}
    ]
  },

  {
    "name": "Dumbbell Shoulder Press",
    "steps": [
      {"no": "01", "title": "Starting Position", "detail": "Hold a dumbbell in each hand at shoulder height, with elbows bent."},
      {"no": "02", "title": "Press Dumbbells Up", "detail": "Push the dumbbells directly overhead, keeping your back straight."},
      {"no": "03", "title": "Lower the Dumbbells", "detail": "Slowly lower the dumbbells back to shoulder height, maintaining control."},
      {"no": "04", "title": "Keep Core Engaged", "detail": "Keep your core tight to prevent arching your lower back during the movement."}
    ]
  },
  
  {
    "name": "Shoulder Lateral Raises",
    "steps": [
      {"no": "01", "title": "Hold Dumbbells", "detail": "Stand with a dumbbell in each hand, arms at your sides."},
      {"no": "02", "title": "Raise Arms Outward", "detail": "Lift the dumbbells out to the sides, keeping a slight bend in your elbows."},
      {"no": "03", "title": "Pause at the Top", "detail": "Pause when your arms reach shoulder height, squeezing your shoulders."},
      {"no": "04", "title": "Lower Slowly", "detail": "Slowly lower the dumbbells back to your sides with control."}
    ]
  },
  {
    "name": "Tricep Dips",
    "steps": [
      {"no": "01", "title": "Position Your Hands", "detail": "Place your hands on a bench or chair, with your fingers facing forward."},
      {"no": "02", "title": "Lower Your Body", "detail": "Bend your elbows to lower your body down, keeping your legs extended."},
      {"no": "03", "title": "Push Up", "detail": "Push through your palms to lift your body back up to the starting position."},
      {"no": "04", "title": "Control the Movement", "detail": "Ensure your elbows point directly behind you as you dip down and push up."}
    ]
  },
  {
    "name": "Bent-Over Rows",
    "steps": [
      {"no": "01", "title": "Bend at the Hips", "detail": "Bend your knees slightly and hinge forward at the hips while keeping your back straight."},
      {"no": "02", "title": "Row the Dumbbells", "detail": "Pull the dumbbells towards your torso, squeezing your shoulder blades together."},
      {"no": "03", "title": "Control the Descent", "detail": "Slowly lower the dumbbells back down to the starting position."},
      {"no": "04", "title": "Keep Core Engaged", "detail": "Engage your core to maintain stability and prevent rounding your back."}
    ]
  },
  {
    "name": "Pull Ups",
    "steps": [
      {"no": "01", "title": "Grip the Bar", "detail": "Grab the pull-up bar with your palms facing away from you, hands slightly wider than shoulder-width."},
      {"no": "02", "title": "Hang from the Bar", "detail": "Hang with your arms fully extended, engaging your shoulders and core."},
      {"no": "03", "title": "Pull Yourself Up", "detail": "Pull your body upwards by squeezing your back muscles, bringing your chin above the bar."},
      {"no": "04", "title": "Lower Slowly", "detail": "Slowly lower your body back down with control to the starting position."}
    ]
  },
  {
    "name": "Bicep Curls",
    "steps": [
      {"no": "01", "title": "Hold Dumbbells", "detail": "Stand with a dumbbell in each hand, arms fully extended and palms facing forward."},
      {"no": "02", "title": "Curl the Dumbbells", "detail": "Bend your elbows to curl the dumbbells towards your shoulders."},
      {"no": "03", "title": "Squeeze at the Top", "detail": "Pause at the top, squeezing your biceps."},
      {"no": "04", "title": "Lower Slowly", "detail": "Lower the dumbbells back down slowly, fully extending your arms."}
    ]
  }

    
  ];
  List extra = [
    {
      "name": "High Knees",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Squats",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Lunges",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Glute Bridges",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Calf Raises",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Rest and Drink",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Plank",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Mountain Climbers",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Russian Twists",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Burpees",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },

    {
      "name": "Rest and Drink",
      "steps": [
        {"no": "01", "title": "Spread Your Arms", "detail": "Stretch your arms to warm up."},
        {"no": "02", "title": "Rest at The Toe", "detail": "Jump using the tips of your feet."},
        {"no": "03", "title": "Adjust Foot Movement", "detail": "Pay attention to leg movements."},
        {"no": "04", "title": "Clapping Both Hands", "detail": "Clap your hands to maintain rhythm."},
      ],
    },
  ];

  int selectedExerciseIndex = 0;

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Tcolor.white,
        centerTitle: true,
        elevation: 0,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            margin: const EdgeInsets.all(8),
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: Tcolor.lightGray,
                borderRadius: BorderRadius.circular(10)),
            child: Image.asset(
              "assets/img/closed_btn.png",
              width: 15,
              height: 15,
              fit: BoxFit.contain,
            ),
          ),
        ),
        actions: [
          InkWell(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.all(8),
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Tcolor.lightGray,
                  borderRadius: BorderRadius.circular(10)),
              child: Image.asset(
                "assets/img/more_btn.png",
                width: 15,
                height: 15,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Tcolor.white,
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Display the exercise names using CupertinoPicker.builder
              Container(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  "Exercises",
                  style: TextStyle(
                    color: Tcolor.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(
                height: 100,
                child: CupertinoPicker.builder(
                  itemExtent: 40,
                  selectionOverlay: Container(
                    width: double.maxFinite,
                    height: 40,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: Tcolor.gray.withOpacity(0.3),
                          width: 1,
                        ),
                        bottom: BorderSide(
                          color: Tcolor.gray.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      selectedExerciseIndex = index; // Update the selected exercise
                    });
                  },
                  childCount: stepArr.length,
                  itemBuilder: (context, index) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          stepArr[index]["name"].toString(),
                          style: TextStyle(
                            color: Tcolor.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 15),

              // Display the details of the selected exercise
              Text(
                stepArr[selectedExerciseIndex]["name"].toString(),
                style: TextStyle(
                  color: Tcolor.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Easy | 390 Calories Burn", // Customize this line based on your requirements
                style: TextStyle(
                  color: Tcolor.gray,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "How To Do It",
                    style: TextStyle(
                      color: Tcolor.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "${stepArr[selectedExerciseIndex]['steps'].length} Steps",
                      style: TextStyle(
                        color: Tcolor.gray,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),

              // Display the steps of the selected exercise
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: stepArr[selectedExerciseIndex]['steps'].length,
                itemBuilder: (context, stepIndex) {
                  var sObj = stepArr[selectedExerciseIndex]['steps'][stepIndex] as Map? ?? {};
                  return StepDetailRow(
                    sObj: sObj,
                    isLast: stepArr[selectedExerciseIndex]['steps'].last == sObj, // Handle styling for the last step
                  );
                },
              ),

              const SizedBox(height: 20),
Center(
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Tcolor.primaryColor1, // Adjust to your desired theme color
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    onPressed: () {
      // Navigate to the FinishedWorkoutView
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FinishedWorkoutView()),
      );
    },
    child: Text(
      "Finish",
      style: TextStyle(color: Tcolor.white, fontSize: 16, fontWeight: FontWeight.bold),
    ),
  ),
),
const SizedBox(height: 20),

            ],
          ),
        ),
      ),
      
    );
  }
}
