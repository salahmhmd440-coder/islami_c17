import 'package:flutter/material.dart';
import 'package:islami_c17/core/app_colors.dart';
import 'package:islami_c17/screens/home/tabs/hadeth_tab.dart';
import 'package:islami_c17/screens/home/tabs/quran_tab.dart';
import 'package:islami_c17/screens/home/tabs/radio_tab.dart';
import 'package:islami_c17/screens/home/tabs/sebha_tab.dart';
import 'package:islami_c17/screens/home/tabs/time_tab.dart';
class HomeScreen extends StatefulWidget {
  static const String routeName = "Home";

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int selectedTab=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: BottomNavigationBar(
            showSelectedLabels: true,
            backgroundColor: AppColors.primary,
            type: BottomNavigationBarType.fixed,
            showUnselectedLabels: true,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.black,
            currentIndex: selectedTab,
            onTap: (value){

              selectedTab=value;
              setState(() {
              });
              },
            items: [
            BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
            icon: selectedTab==0?Container(
              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(24),
              ),

                child:  ImageIcon(AssetImage("assets/images/ic_quran.png"))):ImageIcon(AssetImage("assets/images/ic_quran.png")),label: "Quran"),

            BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                icon:selectedTab==1?Container(
                padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
                decoration: BoxDecoration(
                color: Colors.black12,
                 borderRadius: BorderRadius.circular(24),
                     ),
                child: ImageIcon(AssetImage("assets/images/ic_hadeth.png"))): ImageIcon(AssetImage("assets/images/ic_hadeth.png")),label: "Hadeth"),
            BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                icon:selectedTab==2? Container(
                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ImageIcon(AssetImage("assets/images/ic_radio.png"))):ImageIcon(AssetImage("assets/images/ic_radio.png")),label: "Radio"),
            BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                icon: selectedTab==3?Container(
                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ImageIcon(AssetImage("assets/images/ic_time.png"))):ImageIcon(AssetImage("assets/images/ic_time.png")),label: "Time"),
            BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                icon:selectedTab==4? Container(
                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ImageIcon(AssetImage("assets/images/ic_sebha.png"))):ImageIcon(AssetImage("assets/images/ic_sebha.png")),label: "Sebha"),
            ]),
      body: Stack(
        alignment: Alignment.topCenter,
          children:[
          tabs[selectedTab],
            Image.asset("assets/images/islami_top.png")
        ],
      ),
    );
  }
  List<Widget>tabs=[
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
}
