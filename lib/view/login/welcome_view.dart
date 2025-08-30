import 'package:flutter/material.dart';
import 'package:trial/common/color_extension.dart';

import '../../common widget/round_button.dart';
import '../main_tab/main_tab_view.dart';

class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key});

  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView> {
  
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(backgroundColor: Tcolor.white, body: SafeArea(child: Container(
     width: media.width, padding: const EdgeInsets.symmetric(vertical:15,horizontal: 25 ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        SizedBox(
                  height: media.width * 0.1,
                ),
        Image.asset("assets/img/welcome.png", width: media.width , fit: BoxFit.fitWidth
            ),
              SizedBox(
                  height: media.width * 0.07,
                ),

            Text("Welcome to the fitness app!",
                style: TextStyle(color: Tcolor.black, fontSize: 20,fontWeight: FontWeight.w700),
                ),
            
                Text(
                  "You are all set now, let's reach your \n goal together with us",
                  textAlign: TextAlign.center,
                style: TextStyle(
                  color: Tcolor.gray,
                  fontSize: 12,
                  fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                RoundButton(
                  title: "Go To Home",
                  onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const MainTabView()));
                }),
      ],
    ),
    ),
    ),);
  }
}