import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/common_widget/round_button.dart';
import 'package:FitnessVIP/screen/login/physique_screen.dart';
import 'package:FitnessVIP/screen/login/physique_screen2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/top_tab_view_screen.dart';

class NameScreen extends StatefulWidget {
  const NameScreen({super.key});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/img/Fitness_VIP_logo.webp',
                  width: 100, // Adjust the width as needed
                  height: 100, // Adjust the height as needed
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  "Choose Your Plan",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: TColor.primaryText,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                RoundButton(
                    title: "Workout Plan",
                    isPadding: false,
                    onPressed: () {
                      // Navigate to the workout plan screen
                      context.push(const PhysiqueScreen());
                    }),
                const SizedBox(
                  height: 20,
                ),
                RoundButton(
                    title: "Nutrition Plan",
                    isPadding: false,
                    onPressed: () {
                      // Navigate to the nutrition plan screen
                      context.push(const PhysiqueScreen2());
                    }),
                const SizedBox(
                  height: 20,
                ),
                RoundButton(
                    title: "Skip",
                    isPadding: false,
                    onPressed: () {
                      // Navigate to the health tip screen
                      context.push(const TopTabViewScreen());
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
