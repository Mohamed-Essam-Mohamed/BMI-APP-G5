import 'package:flutter/material.dart';

class UserInfoWidget extends StatelessWidget {
  const UserInfoWidget({
    super.key,
    required this.userInfoText,
    required this.userInfoValue,
    required this.hero1,
    required this.hero2,
    this.onPressedAdd,
    this.onPressedRemove,
  });
  final String userInfoText;
  final int userInfoValue;
  final void Function()? onPressedAdd;
  final void Function()? onPressedRemove;
  final String hero1;
  final String hero2;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        decoration: BoxDecoration(
          color: Color(0xff333244),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: .spaceAround,
          children: [
            Text(
              userInfoText,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Color(0xff8B8C9E),
              ),
            ),
            SizedBox(height: 8),
            Text(
              userInfoValue.toString(),
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: .spaceAround,
              children: [
                FloatingActionButton(
                  heroTag: hero1,
                  backgroundColor: Color(0xff8B8C9E),
                  shape: CircleBorder(),
                  onPressed: onPressedAdd,
                  child: Icon(Icons.add, color: Color(0xffFFFFFF)),
                ),
                FloatingActionButton(
                  heroTag: hero2,
                  backgroundColor: Color(0xff8B8C9E),
                  shape: CircleBorder(),
                  onPressed: onPressedRemove,
                  child: Icon(Icons.remove, color: Color(0xffFFFFFF)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
