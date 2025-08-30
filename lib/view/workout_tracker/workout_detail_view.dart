import 'package:flutter/material.dart';
import 'package:trial/common%20widget/icon_title_next_row.dart';
import 'package:trial/common%20widget/round_button.dart';
import 'package:trial/common/color_extension.dart';
import 'package:trial/view/workout_tracker/exercises_step_details.dart';
import 'package:trial/view/workout_tracker/workout_schedule_view.dart';

import '../../common widget/exercises_set_section.dart';
import 'start_workout.dart';


class WorkoutDetailView extends StatefulWidget {
  final Map dObj;
  const WorkoutDetailView({super.key, required this.dObj});

  @override
  State<WorkoutDetailView> createState() => _WorkoutDetailViewState();
}

class _WorkoutDetailViewState extends State<WorkoutDetailView> {
  String? selectedDifficulty;

  List latestArr = [
    {"image":"assets/img/Workout1.png","title":"Upperbody Workout","time":"Today, 03:00PM"},
    {"image":"assets/img/Workout2.png","title":"Lowerbody Workout","time":"June 05, 02:00PM"},
    
  ];

  List youArr = [
    {"image":"assets/img/barbell.png","title":"Dumbbell"},
    {"image":"assets/img/skipping_rope.png","title":"Skipping Rope"},
    {"image":"assets/img/bottle.png","title":"Bottle 1 Liters"},
    
  ];

  List exercisesArr = [ 
    {
    "name": "Warm up",
    "set":[
    {"image":"assets/img/img_1.png","title":"Dynamic Stretching","value":"2:00"},
    {"image":"assets/img/img_2.png","title":"Jumping Jacks","value":"20x"},
    {"image":"assets/img/img_1.png","title":"Skipping","value":"20x"},
    
    ],
  },

  {
    "name": "Set 1",
    "set":[
     {"image":"assets/img/img_1.png","title":"Push-Ups","value":"12x"},
      {"image":"assets/img/img_2.png","title":"Chest Press","value":"12x"},
      {"image":"assets/img/img_1.png","title":"Chest Flys","value":"12x"},
      {"image":"assets/img/img_1.png","title":"Rest and Drink","value":"2:00"},
    ],
  },

  {
    "name": "Set 2",
    "set":[
      {"image":"assets/img/img_2.png","title":"Dumbbell Shoulder Press","value":"12x"},
      {"image":"assets/img/img_2.png","title":"Shoulder Lateral Raises","value":"12x"},
      {"image":"assets/img/img_1.png","title":"Tricep Dips","value":"12x"},
      {"image":"assets/img/img_1.png","title":"Rest and Drink","value":"2:00"},
    ],
  },

  {
    "name": "Set 3",
    "set":[
    {"image":"assets/img/img_1.png","title":"Bent-Over Rows","value":"12x"},
      {"image":"assets/img/img_2.png","title":"Pull Ups","value":"12x"},
      {"image":"assets/img/img_1.png","title":"Bicep Curls","value":"12x"},
    ],
  }
  ];

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(gradient: LinearGradient(colors: Tcolor.primaryG)),
      child: NestedScrollView(headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverAppBar(
          backgroundColor: Colors.transparent,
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
                "assets/img/black_btn.png",
                width: 15,
                height: 15,
                fit: BoxFit.contain,),
              ),
        ),
      
          actions: [
            InkWell(
            onTap: () {
              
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
                  "assets/img/more_btn.png",
                  width: 15,
                  height: 15,
                  fit: BoxFit.contain,
                  ),
                ),
          ),
          ],
        ),

        SliverAppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          elevation: 0,
          leadingWidth: 0,
          leading: Container(),
          expandedHeight: media.width * 0.5,
          flexibleSpace: Align(
                  alignment: Alignment.center,
                  child: Image.asset("assets/img/detail_top.png", width: media.width * 0.75, height: media.width * 0.8, fit: BoxFit.contain,),
                  
                ),
          ),
        ];
      }, 
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: Tcolor.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight:Radius.circular(25) )),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              SingleChildScrollView(
              child: Column(children: [
            
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: 50,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Tcolor.gray.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(3)),
                  ),
                  SizedBox(
                     height: media.width * 0.05,
                   ),
            
                  
                   Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.dObj["title"].toString(),
                              style: TextStyle(
                                color: Tcolor.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w700),
                            ),
                        
                            Text(
                              "${widget.dObj["exercises"].toString()} | ${widget.dObj["time"].toString()} | 320 Calories Burn",
                              style: TextStyle(
                                color: Tcolor.gray,
                                fontSize: 12,
                                ),
                            ),
                        
                                              
                          ],
                        ),
                      ),
                      TextButton(onPressed: (){},
                      child: Image.asset("assets/img/fav.png", width: 15, height: 15, fit: BoxFit.contain,)
                    )
                    ],
                  ),
                  
                  SizedBox(
                     height: media.width * 0.05,
                   ),
            
                   IconTitleNextRow(
                      icon: "assets/img/time.png",
                      title: "Workout Schedule",
                      time: "11/28, 09:00 AM",
                      color: Tcolor.primaryColor2.withOpacity(0.3),
                      onPressed: (){

                    Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutScheduleView() ) );        
                   }),
            
                   SizedBox(
                     height: media.width * 0.02,
                   ),
            
                   Container(
                        decoration: BoxDecoration(
                          color: Tcolor.secondaryColor2.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 50,
                              height: 50,
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              child: Image.asset(
                                "assets/img/difficulty.png",
                                width: 20,
                                height: 20,
                                fit: BoxFit.contain,
                                color: Tcolor.gray,
                              ),
                            ),
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: selectedDifficulty,
                                  items: ["Beginner", "Intermediate", "Advanced"]
                                      .map((name) => DropdownMenuItem(
                                            value: name,
                                            child: Text(
                                              name,
                                              style: TextStyle(
                                                  color: Tcolor.gray,
                                                  fontSize: 12),
                                            ),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedDifficulty = value;
                                    });
                                  },
                                  isExpanded: true,
                                  hint: Text(
                                    "Choose Difficulty",
                                    style: TextStyle(
                                      color: Tcolor.gray,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      ),
            
                  
            
                  SizedBox(
                     height: media.width * 0.05,
                   ),
            
                   Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      
                            Text(
                              "You'll Need",
                              style: TextStyle(
                                color: Tcolor.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w700),
                            ),
                      TextButton(onPressed: (){},
                      child: Text(
                              "${youArr.length} Items",
                              style: TextStyle(
                                color: Tcolor.gray,
                                fontSize: 12,
                                ),
                            ),
                    )
                    ],
                  ),
            
                   
                    
                    SizedBox(
                      height: media.width * 0.5,
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: youArr.length,
                        itemBuilder: (context,index){
                          var yObj = youArr[index] as Map? ?? {};
                          return Container(
                                margin: const EdgeInsets.all(8),
                                child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                
                                height: media.width * 0.35,
                                width: media.width * 0.35,
                                decoration: BoxDecoration(color: Tcolor.lightGray, borderRadius: BorderRadius.circular(15)),
                                alignment: Alignment.center,
                                child: Image.asset
                                (yObj["image"].toString(),
                                width: media.width * 0.2,
                                height: media.width * 0.2,
                                fit: BoxFit.contain,
                                ),
            
                              ),
            
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                yObj["title"].toString(),
                                style: TextStyle(
                                  color: Tcolor.black,
                                  fontSize: 12,
                                  ),
                                                          ),
                              ),
                            ],
                          ));
                        }),
                    ),
            
                   SizedBox(
                     height: media.width * 0.05,
                   ),
            
                   Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                      
                            Text(
                              "Exercises",
                              style: TextStyle(
                                color: Tcolor.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w700),
                            ),
                      TextButton(
                        onPressed: (){},
                      child: Text(
                              "${youArr.length} Sets",
                              style: TextStyle(
                                color: Tcolor.gray,
                                fontSize: 12),
                                ),
                            )
                    ],
                  ),
                 
            
                  ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: exercisesArr.length,
                      itemBuilder: (context,index){
                        var sObj = exercisesArr[index] as Map? ?? {};
                        return ExercisesSetSection(
                          sObj: sObj,
                          onPressed: (obj){
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ExercisesStepDetails(
                                  eObj: obj,
                                ),
                              ),
                            );
                          },
                        );
                      }),
            
                  SizedBox(
                    height: media.width * 0.1,
                  )
              ],),
            ),
            SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
              
                  RoundButton(
  title: "Start Workout",
  onPressed: () {
    // Navigate to the StartWorkout page when the button is pressed
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StartWorkout(eObj: widget.dObj),
      ),
    );
  },
)

                ],
                ),
            )
            ],
          ),
        ),
      ),
      ),
    );
  }

  
}