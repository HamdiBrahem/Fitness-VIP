import 'package:flutter/material.dart';
import 'package:FitnessVIP/common/color_extension.dart';

class ProfileScreen extends StatelessWidget {
  final String age;
  final String height;
  final String weight;
  final String level;
  final String daysPerWeek;
  final String gender;
  final String goal;

  const ProfileScreen({
    Key? key,
    required this.age,
    required this.height,
    required this.weight,
    required this.level,
    required this.daysPerWeek,
    required this.gender,
    required this.goal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: TColor.secondary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: TColor.secondary,
              child: Text(
                gender == 'Male' ? 'M' : 'F',
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Personal Information',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: TColor.primaryText,
              ),
            ),
            const SizedBox(height: 10),
            ProfileDetail(title: 'Age', value: '$age Yrs'),
            ProfileDetail(title: 'Height', value: height),
            ProfileDetail(title: 'Weight', value: weight),
            const SizedBox(height: 20),
            Text(
              'Training Details',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: TColor.primaryText,
              ),
            ),
            const SizedBox(height: 10),
            ProfileDetail(title: 'Level', value: level),
            ProfileDetail(title: 'Days per Week', value: daysPerWeek),
            ProfileDetail(title: 'Goal', value: goal),
          ],
        ),
      ),
    );
  }
}

class ProfileDetail extends StatelessWidget {
  final String title;
  final String value;

  const ProfileDetail({Key? key, required this.title, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: TColor.txtBG,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              color: TColor.primaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              color: TColor.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}
