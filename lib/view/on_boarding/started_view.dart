
import 'package:flutter/material.dart';
import 'package:trial/view/on_boarding/on_boarding_view.dart';

import '../../common widget/round_button.dart';
import '../../common/color_extension.dart';

class StartedView extends StatefulWidget {
  const StartedView({super.key});

  @override
  State<StartedView> createState() => _StartedViewState();
}

class _StartedViewState extends State<StartedView> {
  
  bool isChangeColor = false;
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Tcolor.white,
      body: Container(
        width: media.width,
        decoration: BoxDecoration(
          gradient: isChangeColor ?  LinearGradient(
            colors: Tcolor.primaryG, begin: Alignment.topLeft,
             end: Alignment.bottomRight): null,
             ),
             child: 
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    const Spacer(),
                  Text(
                    "Fitness",
                    style: TextStyle(
                      color: Tcolor.black,
                      fontSize: 36,
                      fontWeight: FontWeight.w700),
                      ),

                      Text(
                    "Everybody can Train",
                    style: TextStyle(
                      color: Tcolor.gray,
                      fontSize: 18,
                      ),
                    ),

                    const Spacer(),

                    
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: RoundButton(
                          title: "Get Started",
                          type: isChangeColor ? RoundButtonType.textGradient : RoundButtonType.bgGradient,
                          onPressed: (){

                            if(isChangeColor) {
                              //Go Next Screen
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const OnBoardingView()));
                            }else {
                              //Change color
                              setState(() {
                                isChangeColor = true;
                              });
                            }
                          },
                          ),
                      ),
                    )
                ],
                )),
    );
  }
}