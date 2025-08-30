import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:firebase_database/firebase_database.dart'; // Import Firebase Database
import 'package:flutter/material.dart';
import '../../common widget/round_button.dart';
import '../../common widget/setting_row.dart';
import '../../common widget/title_subtitle_cell.dart';
import '../../common/color_extension.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool positive = false;

  // Variables to store user data
  String displayName = '';
  String goal = '';
  String height = '';
  String weight = '';
  String age = '';

  List accountArr = [
    {"image":"assets/img/p_personal.png","name":"Personal Data","tag":"1"},
    {"image":"assets/img/p_achi.png","name":"Achievements","tag":"2"},
    {"image":"assets/img/p_activity.png","name":"Activity History","tag":"3"},
    {"image":"assets/img/p_workout.png","name":"Workout Progress","tag":"4"}
  ];

  List otherArr = [
    {"image":"assets/img/p_contact.png","name":"Contact Us","tag":"5"},
    {"image":"assets/img/p_privacy.png","name":"Privacy Policy","tag":"6"},
    {"image":"assets/img/p_setting.png","name":"Settings","tag":"7"},
  ];

  // Fetch data from Firebase
  void fetchUserProfile() async {
    // Reference to the database (assuming user ID is 'userId')
    final userRef = FirebaseDatabase.instance.ref().child('users').child('personal information'); // Replace 'userId' with the actual user ID

    // Fetch user data from Firebase
    final snapshot = await userRef.get();
    if (snapshot.exists) {
      setState(() {
        displayName = snapshot.child('displayName').value.toString();
        goal = snapshot.child('goal').value.toString();
        height = snapshot.child('height').value.toString();
        weight = snapshot.child('weight').value.toString();
        age = snapshot.child('age').value.toString();
      });
    } else {
      // Handle the case if no data exists
      print('No data available.');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUserProfile(); // Fetch user profile data when the view is initialized
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Tcolor.white,
        centerTitle: true,
        elevation: 0,
        leadingWidth: 0,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          }
        ),
        title: Text(
          "Profile",
          style: TextStyle(
            color: Tcolor.black, fontSize: 16, fontWeight: FontWeight.w700),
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
                fit: BoxFit.contain,),
              ),
        ),
        ],
      ),
      backgroundColor: Tcolor.white,
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    "assets/img/u1.png",
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 15,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName.isNotEmpty ? displayName : "Loading...",
                        style: TextStyle(
                          color: Tcolor.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w500),
                      ),
                      Text(
                        goal.isNotEmpty ? goal : "Loading...",
                        style: TextStyle(
                          color: Tcolor.gray,
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 70,
                  height: 25,
                  child: RoundButton(
                    title: "Edit",
                    type: RoundButtonType.bgGradient,
                    fontSize: 11, fontWeight: FontWeight.w400,
                    onPressed: (){},
                  ),
                )
              ],
              ),
              const SizedBox(height: 15,),
              Row(
                children: [
                  Expanded(
                    child: TitleSubtitleCell(
                      title: height.isNotEmpty ? "$height cm" : "Loading...",
                      subtitle: "Height",
                    ),
                  ),
                  const SizedBox(width: 15,),
                  Expanded(
                    child: TitleSubtitleCell(
                      title: weight.isNotEmpty ? "$weight kg" : "Loading...",
                      subtitle: "Weight",
                    ),
                  ),
                  const SizedBox(width: 15,),
                  Expanded(
                    child: TitleSubtitleCell(
                      title: age.isNotEmpty ? age : "Loading...",
                      subtitle: "Age",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25,),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                decoration: BoxDecoration(
                  color: Tcolor.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Account",
                      style: TextStyle(
                        color: Tcolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700
                      ),
                    ),
                    const SizedBox(height: 8,),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: accountArr.length,
                      itemBuilder: (context, index) {
                        var iObj = accountArr[index] as Map? ?? {};
                        return SettingRow(
                          icon: iObj["image"].toString(),
                          title: iObj["name"].toString(),
                          onPressed: (){},
                        );
                      },
                    )
                  ],
                ),
              ),
              const SizedBox(height: 25,),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                decoration: BoxDecoration(
                  color: Tcolor.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Notification",
                      style: TextStyle(
                        color: Tcolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700
                      ),
                    ),
                    const SizedBox(height: 8,),
                    SizedBox(
                      height: 30,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset("assets/img/p_notification.png",
                            height: 15, width: 15, fit: BoxFit.contain,
                          ),
                          const SizedBox(width: 15,),
                          Expanded(
                            child: Text(
                              "Pop-up Notification",
                              style: TextStyle(
                                color: Tcolor.black,
                                fontSize: 12,
                              ),
                            ),
                          ),

                          CustomAnimatedToggleSwitch<bool>(
                current: positive,
                values: const [false, true],
                spacing: 0.0,
                indicatorSize: const Size.square(30.0),
                animationDuration: const Duration(milliseconds: 200),
                animationCurve: Curves.linear,
                onChanged: (b) => setState(() => positive = b),
                iconBuilder: (context, local, global) {
                  return const SizedBox();
                },
                cursors: const ToggleCursors(
                    defaultCursor: SystemMouseCursors.click),
                onTap: (_) => setState(() => positive = !positive),
                iconsTappable: false,
                wrapperBuilder: (context, global, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                          left: 10.0,
                          right: 10.0,
                          height: 30.0,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                               gradient: LinearGradient(
                                colors: Tcolor.secondaryG),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(50.0)),
                            ),
                          )),
                      child,
                    ],
                  );
                },
                foregroundIndicatorBuilder: (context, global) {
                  return SizedBox.fromSize(
                    size: const Size(10, 10),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Tcolor.white,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(50.0)),
                        boxShadow: const [
                          BoxShadow(
                              color: Colors.black38,
                              spreadRadius: 0.05,
                              blurRadius: 1.1,
                              offset: Offset(0.0, 0.8))
                        ],
                      ),
                    ),
                  );
                },
              ),
                          // Switch component or toggle button
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25,),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                decoration: BoxDecoration(
                  color: Tcolor.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Other",
                      style: TextStyle(
                        color: Tcolor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700
                      ),
                    ),
                    const SizedBox(height: 8,),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: otherArr.length,
                      itemBuilder: (context, index) {
                        var iObj = otherArr[index] as Map? ?? {};
                        return SettingRow(
                          icon: iObj["image"].toString(),
                          title: iObj["name"].toString(),
                          onPressed: (){},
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
    );
  }
}
