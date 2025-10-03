import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/common_widget/top_tab_button.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/exercises/exercises_tab_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/health_tip/health_tip_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/Chat_bot.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/workout_plan/workout_tab_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_tab_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/profile/user_profile.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/profile/profile_screen.dart';
import 'package:FitnessVIP/screen/login/name_screen.dart';

class TopTabViewScreen2 extends StatefulWidget {
  final int initialTab;

  const TopTabViewScreen2({super.key, this.initialTab = 2});

  @override
  State<TopTabViewScreen2> createState() => _TopTabViewScreen2State();
}

class _TopTabViewScreen2State extends State<TopTabViewScreen2>
    with SingleTickerProviderStateMixin {
  var tapArr = [
    "Health Tips",
    "Exercises",
    "Workout Plans",
    "Nutrition Plans",
    "Profile",
    "ChatBot"
  ];

  late int selectTab;
  TabController? controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectTab = widget.initialTab;
    controller = TabController(length: 6, vsync: this, initialIndex: selectTab);
    controller?.addListener(() {
      setState(() {
        selectTab = controller?.index.round() ?? 2;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.secondary,
        centerTitle: false,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            icon: Image.asset(
              'assets/img/back.png',
              width: 30,
              height: 30,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const NameScreen()),
                    (Route<dynamic> route) => false,
              );
            },
          ),
        ),
        leadingWidth: 60,
        title: const Text(
          "VIP Fitness",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 0.5),
            color: TColor.secondary,
            height: 40,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: tapArr.map((name) {
                    var index = tapArr.indexOf(name);

                    return TopTabButton(
                        title: name,
                        isSelect: selectTab == index,
                        onPressed: () {
                          setState(() {
                            selectTab = index;
                            controller?.animateTo(index);
                          });
                        });
                  }).toList(),
                ),
              ),
            ),
          ),

          //TODO: Tab View

          Expanded(
            child: TabBarView(
              controller: controller,
              children: [
                const HealthTipScreen(),
                const ExercisesScreen(),
                const WorkoutScreen(),
                const NutritionScreen(),
                ProfileScreen(
                  age: UserProfile().age,
                  height: UserProfile().height,
                  weight: UserProfile().weight,
                  level: UserProfile().level,
                  daysPerWeek: UserProfile().daysPerWeek,
                  gender: UserProfile().gender,
                  goal: UserProfile().goal,
                ),
                const ChatPage(),
              ],
            ),
          )
        ],
      ),
    );
  }
}
