import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:simple_animation_progress_bar/simple_animation_progress_bar.dart';

import '../../common widget/round_button.dart';
import '../../common/color_extension.dart';
import '../../common/common.dart';

class ResultView extends StatefulWidget {
  DateTime date1; // Represents the current month (e.g., November)
  DateTime date2; // Represents the next month (e.g., December)

   ResultView({super.key, required this.date1, required this.date2});

  @override
  State<ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<ResultView> {
  List statArr = [
    {
      "title": "Body Fat Percentage",
      "month_1_per": "33%",
      "month_2_per": "67%",
    },
    {
      "title": "Strength",
      "month_1_per": "88%",
      "month_2_per": "12%",
    },
    {
      "title": "Muscle Mass Increase",
      "month_1_per": "57%",
      "month_2_per": "43%",
    },
    {
      "title": "Cardiovascular Health",
      "month_1_per": "89%",
      "month_2_per": "11%",
    },
  ];

  @override
  void initState() {
    super.initState();
    // Ensure date1 is set to the current month and date2 to the next month.
    widget.date1 = DateTime(DateTime.now().year, DateTime.now().month);
    widget.date2 = DateTime(DateTime.now().year, DateTime.now().month + 1);
  }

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
          "Result",
          style: TextStyle(
              color: Tcolor.black, fontSize: 16, fontWeight: FontWeight.w700),
        ),
        actions: [
          InkWell(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.all(8),
              height: 40,
              width: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Tcolor.lightGray,
                  borderRadius: BorderRadius.circular(10)),
              child: Image.asset(
                "assets/img/share.png",
                width: 15,
                height: 15,
                fit: BoxFit.contain,
              ),
            ),
          ),
          InkWell(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.all(8),
              height: 40,
              width: 40,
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
          )
        ],
      ),
      backgroundColor: Tcolor.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              // Statistic Tab UI
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 10),
                    height: media.width * 0.5,
                    width: double.maxFinite,
                    child: LineChart(
                      LineChartData(
                        lineTouchData: const LineTouchData(
                          enabled: true,
                          handleBuiltInTouches: false,
                        ),
                        lineBarsData: lineBarsDataComparison,
                        minY: -0.5,
                        maxY: 110,
                        titlesData: FlTitlesData(
                          show: true,
                          leftTitles: const AxisTitles(),
                          topTitles: const AxisTitles(),
                          bottomTitles: AxisTitles(
                            sideTitles: rightTitles,
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: rightTitles,
                          ),
                        ),
                        gridData: FlGridData(
                          show: true,
                          drawHorizontalLine: true,
                          horizontalInterval: 25,
                          drawVerticalLine: false,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(
                              color: Tcolor.lightGray,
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
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        dateToString(widget.date1, formatStr: "MMMM"),
                        style: TextStyle(
                            color: Tcolor.gray,
                            fontSize: 16,
                            fontWeight: FontWeight.w700),
                      ),
                      Text(
                        dateToString(widget.date2, formatStr: "MMMM"),
                        style: TextStyle(
                            color: Tcolor.gray,
                            fontSize: 16,
                            fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: statArr.length,
                      itemBuilder: (context, index) {
                        var iObj = statArr[index] as Map? ?? {};

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(
                              height: 15,
                            ),
                            Text(
                              iObj["title"].toString(),
                              style: TextStyle(
                                  color: Tcolor.gray,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 25,
                                  child: Text(
                                    iObj["month_1_per"].toString(),
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                        color: Tcolor.gray, fontSize: 12),
                                  ),
                                ),
                                SimpleAnimationProgressBar(
                                  height: 10,
                                  width: media.width - 120,
                                  backgroundColor: Tcolor.primaryColor1,
                                  foregrondColor: const Color(0xffFFB2B1),
                                  ratio: calculateRatio(
                                      iObj["month_1_per"], iObj["month_2_per"]),
                                  direction: Axis.horizontal,
                                  curve: Curves.fastLinearToSlowEaseIn,
                                  duration: const Duration(seconds: 3),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                SizedBox(
                                  width: 25,
                                  child: Text(
                                    iObj["month_2_per"].toString(),
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      color: Tcolor.gray,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }),
                  RoundButton(
                      title: "Back to Home",
                      onPressed: () {
                        Navigator.pop(context);
                      }),
                  const SizedBox(
                    height: 15,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<LineChartBarData> get lineBarsDataComparison => [
        LineChartBarData(
          isCurved: true,
          gradient: LinearGradient(colors: Tcolor.primaryG),
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
          spots: [
            FlSpot(1, 33), // Example data for month 1 (e.g., Body Fat Percentage)
            FlSpot(2, 67), // Example data for month 2 (e.g., Body Fat Percentage)
          ],
        ),
        LineChartBarData(
          isCurved: true,
          gradient: LinearGradient(colors: [
            Tcolor.secondaryColor2.withOpacity(0.5),
            Tcolor.secondaryColor1.withOpacity(0.5)
          ]),
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
          spots: [
            FlSpot(1, 88), // Example data for month 1 (e.g., Strength)
            FlSpot(2, 12), // Example data for month 2 (e.g., Strength)
          ],
        ),
      ];

  double calculateRatio(String month1, String month2) {
    double value1 = double.tryParse(month1.replaceAll('%', '')) ?? 0.0;
    double value2 = double.tryParse(month2.replaceAll('%', '')) ?? 0.0;
    return value1 / 100.0; // Adjust logic as needed to show progress ratio
  }

  SideTitles get rightTitles => SideTitles(
        getTitlesWidget: rightTitleWidgets,
        showTitles: true,
        interval: 20,
        reservedSize: 40,
      );

  Widget rightTitleWidgets(double value, TitleMeta meta) {
    String text;
    if (value == 0) {
      text = "0";
    } else if (value == 20) {
      text = "20";
    } else if (value == 40) {
      text = "40";
    } else if (value == 60) {
      text = "60";
    } else if (value == 80) {
      text = "80";
    } else if (value == 100) {
      text = "100";
    } else {
      text = "";
    }
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        color: Tcolor.gray,
      ),
    );
  }
}
