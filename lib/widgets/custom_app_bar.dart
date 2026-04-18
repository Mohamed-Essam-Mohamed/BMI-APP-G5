import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xff1C2135),
      title: Text(
        "BMI Calculator",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Color(0xffFFFFFF),
        ),
      ),
      centerTitle: true,
      // toolbarHeight: 50,
      elevation: 50,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(40);
}
