import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:beauty_salon/src/MainScreens/auth/login.dart';
import 'package:beauty_salon/src/MainScreens/auth/signUp.dart';
import 'package:beauty_salon/src/MainScreens/auth/widget/authBody.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:beauty_salon/src/MainWidgets/customMove.dart';

class AuthScreen extends StatefulWidget {
  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return AuthBody(
        authChild: AnimationLimiter(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomMoveList(data: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset("assets/icon/logo.png"),
            ),
            SizedBox(height: 23),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.7,
                child: Text(
                  "ابحث عن العقارات بسهولة  و اضف العقار الخاص بك",
                  textAlign: TextAlign.right,
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            SizedBox(height: 100),
            CustomBtn(
              text: "تسجيل دخول",
              onTap: () => push(LoginScreen()),
              txtColor: Theme.of(context).accentColor.withOpacity(1),
              color: Colors.white,
              padding:
                  EdgeInsets.only(top: 10, right: 30, left: 30, bottom: 10),
            ),
            CustomBtn(
              text: "انشاء حساب",
              onTap: () => push(SignUpScreen()),
              txtColor: Colors.white,
              color: Colors.transparent,
              padding:
                  EdgeInsets.only(top: 10, right: 30, left: 30, bottom: 10),
            )
          ])
        ],
      ),
    ));
  }
}
