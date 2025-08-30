
import 'package:flutter/material.dart';
import 'package:trial/common%20widget/on_boarding_page.dart';
import 'package:trial/view/login/signup_view.dart';

import '../../common/color_extension.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  int selectPage = 0;
PageController controller = PageController();

@override
void initState() {
  super.initState();
  
  controller.addListener(() {
    selectPage = controller.page?.round() ?? 0;

    setState(() {
      
    });
  });
}

List pageArr = [
  {
    "title":"Track Your Goal",
    "subtitle":"No worries if settling goals feels challenging, we're here to guide you every step of the way, helping you define and achieve them!",
    "image":"assets/img/on_1.png",
  },
  {"title": "Get Burn", "subtitle": "Let’s keep pushing! The burn is temporary, but the pride of achieving your goals lasts forever. Don’t quit now and turn that momentary discomfort into lasting strength!", "image": "assets/img/on_2.png",},
  {"title": "Eat Well", "subtitle": "Kickstart your journey to a healthy lifestyle with us and discover how fun and rewarding healthy living can be!", "image": "assets/img/on_3.png",},
  {"title": "Improve Sleep Quality", "subtitle": "Boost your sleep quality with us and wake up each morning feeling refreshed and in a great mood!", "image": "assets/img/on_4.png",},
];

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: Tcolor.white,
      body: Stack(
        alignment: Alignment.bottomRight,
        children: [

          PageView.builder(
            controller: controller,
            itemCount: pageArr.length,
            itemBuilder: (context, index) {
              var pObj = pageArr[index] as Map? ?? {};
              return OnBoardingPage(pObj: pObj);

          } ),

          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [

                SizedBox(
                  width: 70,
                  height: 70,
                  child: CircularProgressIndicator(
                    color: Tcolor.primaryColor1,
                    value: (selectPage + 1) / 4,
                    strokeWidth: 2,
                  ),
                ),

                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(color: Tcolor.primaryColor1, borderRadius: BorderRadius.circular(35)),
                  child: IconButton(icon: Icon(Icons.navigate_next, color: Tcolor.white, ), onPressed: (){
                
                      if(selectPage <3) {
                
                        selectPage = selectPage + 1;
                        
                        controller.animateToPage(selectPage, duration: const Duration(milliseconds: 600), curve: Curves.bounceInOut);

                        controller.jumpToPage(selectPage);

                        setState(() {
                          
                        });
                
                      }else{
                        print("Open Welcome Screen");
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupView() ));
                      }
                      
                  },),
                ),

                
              ],
            ),
          )
        ],
      ),
    );
  }
}