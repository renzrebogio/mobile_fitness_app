import 'package:flutter/material.dart';
import 'package:trial/common%20widget/tab_button.dart';

import '../../common/color_extension.dart';
import '../home/home_view.dart';
import '../profile/profile_view.dart';
import '../progress result/result_view.dart';
import '../workout_tracker/workout_tracker_view.dart';

class MainTabView extends StatefulWidget {
  const MainTabView({super.key});

  @override
  State<MainTabView> createState() => _MainTabViewState();
}

class _MainTabViewState extends State<MainTabView> {
  int selectTab = 0;
  final PageStorageBucket pageBucket = PageStorageBucket();
  Widget currentTab = const HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tcolor.white,
      body: PageStorage(
        bucket: pageBucket,
        child: currentTab,
      ),
      bottomNavigationBar: BottomAppBar(
        child: Container(
          decoration: BoxDecoration(color: Tcolor.white, boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 2, offset: Offset(0, -2))
          ]),
          height: kToolbarHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TabButton(
                icon: "assets/img/home_tab.png",
                selectIcon: "assets/img/home_tab_select.png",
                isActive: selectTab == 0,
                onTap: () {
                  selectTab = 0;
                  currentTab = const HomeView();
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
              TabButton(
                icon: "assets/img/activity_tab.png",
                selectIcon: "assets/img/activity_tab_select.png",
                isActive: selectTab == 1,
                onTap: () {
                  selectTab = 1;
                  currentTab = const WorkoutTrackerView();
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
              const SizedBox(width: 40),
              TabButton(
                icon: "assets/img/stat_tab.png",
                selectIcon: "assets/img/stat_tab_select.png",
                isActive: selectTab == 2,
                onTap: () {
                  selectTab = 2;
                  // Define date1 and date2
                  DateTime date1 = DateTime.now();
                  DateTime date2 = DateTime.now().add(const Duration(days: 1));

                  // Navigate to ResultView with dates
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultView(
                        date1: date1,
                        date2: date2,
                      ),
                    ),
                  );

                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
              TabButton(
                icon: "assets/img/profile_tab.png",
                selectIcon: "assets/img/profile_tab_select.png",
                isActive: selectTab == 3,
                onTap: () {
                  selectTab = 3;
                  currentTab = const ProfileView();
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
