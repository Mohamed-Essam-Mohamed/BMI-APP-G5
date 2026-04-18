import 'package:bmi/data/bmi_user.dart';
import 'package:bmi/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class ResultBmiScreen extends StatelessWidget {
  const ResultBmiScreen({super.key});
  static String routeName = "ResultScreenBmi";
  @override
  Widget build(BuildContext context) {
    var arg = ModalRoute.of(context)?.settings.arguments as BmiUser;
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            SizedBox(height: 20),
            Text(
              "Your Result",
              style: TextStyle(
                fontSize: 40,
                fontWeight: .bold,
                color: Color(0xffFFFFFF),
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(25),
                margin: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  spacing: 20,
                  children: [
                    Text(
                      arg.resultBmi,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: .bold,
                        color: arg.categoryColor,
                      ),
                    ),
                    Text(
                      arg.calculateBmi.toString(),
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: .bold,
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                    SizedBox(height: 20),

                    Text(
                      arg.healthAdvice,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: .w400,
                        color: Color(0xff8B8C9E),
                      ),
                      textAlign: .center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        color: Color(0xffE83D67),
        padding: EdgeInsets.all(30),
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: Text(
          "Re-Calculate",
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
