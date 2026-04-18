import 'dart:math';

import 'package:bmi/data/bmi_user.dart';
import 'package:bmi/screens/result_screen_bmi.dart';
import 'package:bmi/widgets/custom_app_bar.dart';
import 'package:bmi/widgets/gender_select_widget.dart';
import 'package:bmi/widgets/user_info_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  static String routeName = "HomeScreen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;

  double height = 180;

  int weight = 70;

  int age = 23;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 25,
          children: [
            // section 1
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  GenderSelectWidget(
                    imagePathPng: "assets/icons/male_icon.png",
                    genderText: "Male",
                    isSelected: isMale,
                    onTap: () {
                      isMale = true;
                      setState(() {});
                    },
                  ),
                  GenderSelectWidget(
                    imagePathPng: "assets/icons/female_icon.png",
                    genderText: "Female",
                    isSelected: !isMale,
                    onTap: () {
                      isMale = false;
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
            // section 2
            Expanded(
              child: Container(
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Column(
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: height.round().toString(),
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        children: [
                          TextSpan(
                            text: "cm",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff8B8C9E),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Slider(
                      value: height,
                      onChanged: (height) {
                        this.height = height;
                        setState(() {});
                      },
                      min: 50,
                      max: 250,
                      activeColor: Color(0xffEB1555),
                      inactiveColor: Color(0xff8B8C9E),
                    ),
                  ],
                ),
              ),
            ),
            // section 3
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  UserInfoWidget(
                    hero1: "hero1",
                    hero2: "hero2",
                    userInfoText: "Weight",
                    userInfoValue: weight,
                    onPressedAdd: () {
                      weight++;
                      setState(() {});
                    },
                    onPressedRemove: () {
                      if (weight > 0) {
                        weight--;
                        setState(() {});
                      }
                    },
                  ),
                  UserInfoWidget(
                    hero1: "hero3",
                    hero2: "hero4",
                    userInfoText: "Age",
                    userInfoValue: age,
                    onPressedAdd: () {
                      age++;
                      setState(() {});
                    },
                    onPressedRemove: () {
                      if (age > 0) {
                        age--;
                        setState(() {});
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        color: Color(0xffE83D67),
        padding: EdgeInsets.all(30),
        onPressed: () {
          // double calculateBmi = weight / pow(height / 100, 2);
          // print("Gender $isMale");
          // print("Height $height");
          // print("Weight $weight");
          // print("Age $age");
          var user = BmiUser(
            isMale: isMale,
            height: height,
            weight: weight,
            age: age,
          );
          // Navigator.of(context).push(
          //   MaterialPageRoute(
          //     builder: (context) => ResultScreenBmi(bmiUser: user),
          //   ),
          // );
          Navigator.of(
            context,
          ).pushNamed(ResultBmiScreen.routeName, arguments: user);
        },
        child: Text(
          "Calculate",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}
