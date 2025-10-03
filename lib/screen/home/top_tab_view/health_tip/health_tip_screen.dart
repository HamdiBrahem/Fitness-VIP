import 'package:flutter/material.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/health_tip/health_tip_details_screen.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/health_tip/health_tip_details_screen2.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/health_tip/health_tip_details_screen3.dart';
import 'package:FitnessVIP/screen/home/top_tab_view/health_tip/health_tip_row.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class HealthTipScreen extends StatefulWidget {
  const HealthTipScreen({super.key});

  @override
  State<HealthTipScreen> createState() => _HealthTipScreenState();
}

class _HealthTipScreenState extends State<HealthTipScreen> {
  List<dynamic> listArr = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: FirebaseFirestore.instance.collection('Healthtips').get(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return Text('Something went wrong');
          }

          if (snapshot.connectionState == ConnectionState.done) {
            listArr = snapshot.data!.docs.map((DocumentSnapshot document) {
              Map<String, dynamic> data = document.data()! as Map<String, dynamic>;
              return {
                "title": data['title'],
                "subtitle": data['subtitle'],
              };
            }).toList();

            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              itemBuilder: (context, index) {
                return StatefulBuilder(
                  builder: (context, setState) {
                    var obj = listArr[index];
                    return HealthTipRow(
                      obj: obj,
                      index: index,
                      onPressed: () {
                        if (index == 0) {
                          // Navigate to HealthTipDetailScreen
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HealthTipDetailScreen(),
                            ),
                          );
                        }else if (index == 1) {
                          // Navigate to HealthTipDetailScreen2
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HealthTipDetailScreen2(),
                            ),
                          );
                        }else if (index == 2) {
                          // Navigate to HealthTipDetailScreen2
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HealthTipDetailScreen3(),
                            ),
                          );
                        }
                        // Handle other index values if needed
                        setState(() {});
                      },
                    );
                  },
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: listArr.length,
            );
          }

          return const CircularProgressIndicator();
        },
      ),
    );
  }
}