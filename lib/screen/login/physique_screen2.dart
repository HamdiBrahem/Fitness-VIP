import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';
import 'package:FitnessVIP/common_widget/round_button.dart';
import 'package:FitnessVIP/common_widget/round_title_value_button.dart';
import 'package:FitnessVIP/screen/login/select_age_screen.dart';
import 'package:FitnessVIP/screen/login/select_height_screen.dart';
import 'package:FitnessVIP/screen/login/select_level_screen.dart';
import 'package:FitnessVIP/screen/login/select_weight_screen.dart';
import 'package:FitnessVIP/screen/login/select_gender_screen.dart';
import 'package:FitnessVIP/screen/login/select_goal_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/ai_model_prediction2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_detail_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_detail_screen2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/Nutrition_plan/nutrition_detail_screen3.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/profile/user_profile2.dart';


class PhysiqueScreen2 extends StatefulWidget {
  const PhysiqueScreen2({super.key});

  @override
  State<PhysiqueScreen2> createState() => _PhysiqueScreen2State();
}

class _PhysiqueScreen2State extends State<PhysiqueScreen2> {
  Map<String, int> genderMapping = {
    'Male': 1,
    'Female': 0,
  };

  Map<String, int> levelMapping = {
    'Beginner': 1,
    'Intermediate': 2,
    'Advanced': 3,
  };

  Map<String, int> goalMapping = {
    'Weight loss': 1,
    'Muscle gain': 2,
    'Strength': 3,
  };

  String selectAge = "20";
  String selectHeight = "1 m 70 cm";
  String selectWeight = "78 KG";
  String selectLevel = "Beginner";
  String selectGender = "Male";
  String selectGoal = "Strength";

  void _makeRequest() {
    int age = int.parse(selectAge);  // Convert age from string to integer
    int weight = int.parse(selectWeight.split(' ')[0]);  // Assuming format "XX KG"
    int heightCm = (int.parse(selectHeight.split(' ')[0]) * 100) + int.parse(selectHeight.split(' ')[2]);  // Assuming format "X m XX cm"
    int gender = genderMapping[selectGender] ?? 1;  // Default to 'Male' if not found
    int level = levelMapping[selectLevel] ?? 1;  // Default to 'Beginner' if not found
    int goals = goalMapping[selectGoal] ?? 1;  // Default to 'Strength' if not found


    // Store user details in singleton
    UserProfile2 userProfile2 = UserProfile2();
    userProfile2.age = selectAge;
    userProfile2.height = selectHeight;
    userProfile2.weight = selectWeight;
    userProfile2.level = selectLevel;
    userProfile2.gender = selectGender;
    userProfile2.goal = selectGoal;

    getPrediction(heightCm, weight, age, gender, level, goals).then((result) {
      int predictionIndex = result[0]; // Extract the predicted index from the result
      print('Prediction index: $predictionIndex');

      // Navigate to the corresponding workout plan page based on the prediction index
      switch (predictionIndex) {
        case 1:
          context.push(NutritionDetailScreen());
          break;
        case 2:
          context.push(NutritionDetailScreen2());
          break;
        case 3:
          context.push(NutritionDetailScreen3());
          break;

        default:
          print('Unexpected prediction index: $predictionIndex');
          break;
      }
      // Optionally, navigate to another screen or show results in the UI
    }).catchError((error) {
      print('Error: $error');
      // Display error message to the user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('An error occurred. Please try again later.'),
          duration: Duration(seconds: 3),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 45),
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                Text(
                  "Enter Your Details",
                  style: TextStyle(
                    color: TColor.primaryText,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                RoundTitleValueButton(
                    title: "Age",
                    value: "$selectAge Yrs",
                    onPressed: () {
                      showModalBottomSheet(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return SelectAgeScreen(didChange: (val) {
                              setState(() {
                                selectAge = val;
                              });
                            });
                          });
                    }),
                RoundTitleValueButton(
                    title: "Gender",
                    value: selectGender,
                    onPressed: () {
                      showModalBottomSheet(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return SelectGenderScreen(didChange: (val) {
                              setState(() {
                                selectGender = val;
                              });
                            });
                          });
                    }),

                RoundTitleValueButton(
                    title: "Height",
                    value: selectHeight,
                    onPressed: () {
                      showModalBottomSheet(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return SelectHeightScreen(didChange: (val) {
                              setState(() {
                                selectHeight = "${val["m"]} ${val["cm"]}";
                              });
                            });
                          });
                    }),
                RoundTitleValueButton(
                    title: "Weight",
                    value: selectWeight,
                    onPressed: () {
                      showModalBottomSheet(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return SelectWeightScreen(didChange: (val) {
                              setState(() {
                                selectWeight = val;
                              });
                            });
                          });
                    }),
                RoundTitleValueButton(
                    title: "Level",
                    value: selectLevel,
                    onPressed: () {
                      showModalBottomSheet(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return SelectLevelScreen(didChange: (val) {
                              setState(() {
                                selectLevel = val;
                              });
                            });
                          });
                    }),
                RoundTitleValueButton(
                    title: "Goal",
                    value: selectGoal,
                    onPressed: () {
                      showModalBottomSheet(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return SelectGoalScreen(didChange: (val) {
                              setState(() {
                                selectGoal = val;
                              });
                            });
                          });
                    }),
                const SizedBox(
                  height: 10,
                ),

                RoundButton(title: "Confirm Details", isPadding: false, onPressed: (){
                  _makeRequest();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('This is the best nutrition plan for your body!'),
                      duration: Duration(seconds: 5), // Adjust duration as needed
                    ),
                  );
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
