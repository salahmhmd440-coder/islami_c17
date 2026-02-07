import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_c17/core/app_colors.dart';
import 'package:islami_c17/core/app_style.dart';

import 'screens/home/home_Screen.dart';

class IntroductionScreens extends StatelessWidget {
  static const String routeName="IntroductionScreen";
   IntroductionScreens({super.key});

  var listPageViewModel=[
    PageViewModel(
      titleWidget: Text("Welcome To Islmi App",
        style:AppStyle.titleStyle),
      body: "",
      image:Image.asset("assets/images/intro 1.png"),
    ),
    PageViewModel(

      titleWidget: Text("Welcome To Islmi App",
          style:AppStyle.titleStyle),
      bodyWidget: Text("We Are Very Excited To Have You In Our Community",
      textAlign: TextAlign.center,
      style: AppStyle.bodyStyle,),

      image:Image.asset("assets/images/intro 2.png"),
    ),
    PageViewModel(

      titleWidget: Text("Reading the Quran",
          style:AppStyle.titleStyle),
      bodyWidget: Text("Read, and your Lord is the Most Generous",
        textAlign: TextAlign.center,
        style:AppStyle.bodyStyle ,),

      image: Image.asset("assets/images/intro3.png"),
    ), PageViewModel(

      titleWidget: Text("Bearich",
          style:AppStyle.titleStyle),
      bodyWidget: Text("Praise the name of your Lord, the Most High",
        textAlign: TextAlign.center,
      style: AppStyle.bodyStyle,),
      image: Image.asset("assets/images/intro4.png"),
    ), PageViewModel(

      titleWidget: Text("Holy Quran Radio",
          style:AppStyle.titleStyle),
      bodyWidget: Text("You can listen to the Holy Quran Radio through the application for free and easily",
        textAlign: TextAlign.center,
        style:AppStyle.bodyStyle ,),

      image: Image.asset("assets/images/intro5.png"),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: Color(0xFF202020),
      pages: listPageViewModel,
      showNextButton: false,
      bodyPadding: EdgeInsets.only(top: 228),
      globalHeader: Image.asset("assets/images/islami_top.png"),
      done:  Text("Done",style: AppStyle.bodyStyle,),

      dotsDecorator: DotsDecorator(
        color: Color(0xFF707070),
        activeColor: AppColors.primary,
          size: Size(8, 8),
        activeSize: Size(14,10 ),
        activeShape: OutlineInputBorder(borderRadius: BorderRadius.circular(8))
      ),
      showSkipButton: true,
      skip: Text("skip",style: AppStyle.bodyStyle,),
      back: Icon(Icons.arrow_back_ios,color:AppColors.primary,),
      showBackButton: true,

      onDone: () {
       Navigator.pushNamed(context, HomeScreen.routeName);
      },
    );
  }
}
