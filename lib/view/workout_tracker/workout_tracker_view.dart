
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:trial/common/color_extension.dart';
import 'package:trial/view/workout_tracker/workout_detail_view.dart';

import '../../common widget/round_button.dart';
import '../../common widget/upcoming_workout_row.dart';
import '../../common widget/what_train_row.dart';

class WorkoutTrackerView extends StatefulWidget {
  const WorkoutTrackerView({super.key});

  @override
  State<WorkoutTrackerView> createState() => _WorkoutTrackerViewState();
}

class _WorkoutTrackerViewState extends State<WorkoutTrackerView> {

  List latestArr = [
    {"image":"assets/img/Workout1.png","title":"Upperbody Workout","time":"Today, 09:00AM"},
    {"image":"assets/img/Workout2.png","title":"Lowerbody Workout","time":"Today, 02:00PM"},
    
  ];

  List whatArr = [
    {"image":"assets/img/what_1.png","title":"Upperbody Workout","exercises":"12 Exercises","time":"45 mins"},
    {"image":"assets/img/what_2.png","title":"Lowerbody Workout","exercises":"12 Exercises","time":"45 mins"},
    {"image":"assets/img/what_3.png","title":"Fullbody Workout","exercises":"14 Exercises","time":"1 hr"},
    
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
            height: 40,
            width: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: Tcolor.lightGray,
                borderRadius: BorderRadius.circular(10)),
            child: Image.asset(
              "assets/img/black_btn.png",
              width: 15,
              height: 15,
              fit: BoxFit.contain,
            ),
          ),
        ),
          
          
          title: Text(
            "Workout Tracker",
            style: TextStyle(
              color: Tcolor.white, fontSize: 16, fontWeight: FontWeight.w700),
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
          expandedHeight: media.width * 0.5,
          flexibleSpace: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  height: media.width*0.5,
                  width: double.maxFinite,
                  child: LineChart(
                    LineChartData(
                      
                lineTouchData: LineTouchData(
                  enabled: true,
                  handleBuiltInTouches: false,
                  touchCallback: (FlTouchEvent event, LineTouchResponse? response) {
                    if (response == null || response.lineBarSpots == null) {
                      return;
                    }
                    // if (event is FlTapUpEvent) {
                    //   final spotIndex = response.lineBarSpots!.first.spotIndex;
                    //   showingTooltipOnSpots.clear();
                    //   setState(() {
                        
                    //       showingTooltipOnSpots.add(spotIndex);
                        
                    //   });
                    // }
                    },
                    mouseCursorResolver:
                      (FlTouchEvent event, LineTouchResponse? response) {
                    if (response == null || response.lineBarSpots == null) {
                      return SystemMouseCursors.basic;
                    }
                    return SystemMouseCursors.click;
                                    },
                                    getTouchedSpotIndicator:
                      (LineChartBarData barData, List<int> spotIndexes) {
                    return spotIndexes.map((index) {
                      return TouchedSpotIndicatorData(
                          const FlLine(
                          color: Colors.transparent,
                        ),
                        FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) =>
                              FlDotCirclePainter(
                            radius: 3,
                            color: Colors.white,
                            strokeWidth: 3,
                            strokeColor: Tcolor.secondaryColor1,
                          ),
                        ),
                      );
                    }).toList();
                                    },
                                    touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (touchedSpot) => Tcolor.secondaryColor1,
                    tooltipRoundedRadius: 20,
                    getTooltipItems: (List<LineBarSpot> lineBarsSpot) {
                      return lineBarsSpot.map((lineBarSpot) {
                        return LineTooltipItem(
                          "${lineBarSpot.x.toInt()} mins ago",
                          const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }).toList();
                    },
                                    ),
                                  ),
                                  lineBarsData: lineBarsData1,
                                  minY: -0.5,
                                  maxY: 110,
                                  titlesData: FlTitlesData(
                                    show: true,
                                    leftTitles: const AxisTitles(),
                                    topTitles: const AxisTitles(),
                                    bottomTitles: AxisTitles(
                                      sideTitles:bottomTitles
                                    ),
                                    rightTitles: AxisTitles(
                                      sideTitles:rightTitles
                                    ),
                                  ),
                                
                           gridData: FlGridData(
                            show: true,
                            drawHorizontalLine: true,
                            horizontalInterval: 25,
                            drawVerticalLine: false,
                            getDrawingHorizontalLine: (value) {
                              return FlLine(
                               color:Tcolor.white.withOpacity(0.15),
                               strokeWidth: 2,
                              );
                           },
                         ),
                         borderData: FlBorderData(
                           show: true,
                           border: Border.all(
                            color: Colors.transparent,
                         ),
                       ),
                     ),
                  ),
                ),
          ),
        ];
      }, 
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Tcolor.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight:Radius.circular(25) )),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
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


                 Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text(
                      "Upcoming Workout",
                      style: TextStyle(
                        color: Tcolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                  ),
                    TextButton(onPressed: (){}, child: Text(
                      "See More",
                      style: TextStyle(
                        color: Tcolor.gray,
                        fontSize: 14,
                        fontWeight: FontWeight.w700),
                  ),)
                  ],
                ),
                  
                  ListView.builder(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: latestArr.length,
                    itemBuilder: (context,index){
                      var wObj = latestArr[index] as Map? ?? {};
                      return  UpcomingWorkoutRow(wObj: wObj);
                    }),

                 SizedBox(
                   height: media.width * 0.05,
                 ),
                 Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text(
                      "What do you Want To Train?",
                      style: TextStyle(
                        color: Tcolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                  ),
                    
                  ],
                ),

                ListView.builder(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: whatArr.length,
                    itemBuilder: (context,index){
                      var wObj = whatArr[index] as Map? ?? {};
                      return InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => WorkoutDetailView(dObj: wObj)));
                        },
                        child: WhatTrainRow(wObj: wObj) );
                    }),

                SizedBox(
                  height: media.width * 0.1,
                )
            ],),
          ),
        ),
      )),
    );
  }

  LineTouchData get lineTouchData1 => LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (touchedSpot) => Colors.blueGrey.withOpacity(0.8),
        ),
      );
       List<LineChartBarData> get lineBarsData1 => [
        lineChartBarData1_1,
        lineChartBarData1_2,
      ];
      LineChartBarData get lineChartBarData1_1 => LineChartBarData(
        isCurved: true,
        color: Tcolor.white,
        barWidth: 4,
        isStrokeCapRound: true,
        dotData:  const FlDotData(show: false),
        belowBarData: BarAreaData(show: false),
        spots: const [
          FlSpot(1, 35),
          FlSpot(2, 70),
          FlSpot(3, 40),
          FlSpot(4, 80),
          FlSpot(5, 25),
          FlSpot(6, 70),
          FlSpot(7, 35),
        ],
      );

  LineChartBarData get lineChartBarData1_2 => LineChartBarData(
        isCurved: true,
        color: Tcolor.white.withOpacity(0.5),
        barWidth: 2,
        isStrokeCapRound: true,
        dotData:  const FlDotData(show: false),
        belowBarData: BarAreaData(
          show: false,
          
        ),
        spots: const [
         FlSpot(1, 80),
          FlSpot(2, 50),
          FlSpot(3, 90),
          FlSpot(4, 40),
          FlSpot(5, 80),
          FlSpot(6, 35),
          FlSpot(7, 60), 
        ],
      );
        SideTitles get rightTitles => SideTitles(
        getTitlesWidget: rightTitleWidgets,
        showTitles: true,
        interval: 20,
        reservedSize: 40,
      );
      Widget rightTitleWidgets(double value, TitleMeta meta) {
    
    String text;
    switch (value.toInt()) {
      case 0:
        text = '0%';
        break;
      case 20:
        text = '20%';
        break;
      case 40:
        text = '40%';
        break;
      case 60:
        text = '60%';
        break;
      case 80:
        text = '80%';
        break;
        case 100:
        text = '100%';
        break;
      default:
        return Container();
    }

    return Text(text, style: TextStyle(
      color: Tcolor.white,
      fontSize: 12,
    ), textAlign: TextAlign.center);

    
  }

      SideTitles get bottomTitles => SideTitles(
        showTitles: true,
        reservedSize: 32,
        interval: 1,
        getTitlesWidget: bottomTitleWidgets,
      );

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    var style = TextStyle(
      color: Tcolor.white,
      fontSize: 12,
    );
    Widget text;
    switch (value.toInt()) {
      case 1:
        text =  Text('Sun', style: style);
        break;
      case 2:
        text =  Text('Mon', style: style);
        break;
      case 3:
        text =  Text('Tue', style: style);
        break;
        case 4:
        text =  Text('Wed', style: style);
        break;
      case 5:
        text =  Text('Thu', style: style);
        break;
      case 6:
        text =  Text('Fri', style: style);
        break;
        case 7:
        text =  Text('Sat', style: style);
        break;
      default:
        text = const Text('');
        break;
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10,
      child: text,
    );
  }
}