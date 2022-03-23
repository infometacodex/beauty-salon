import 'package:flutter/material.dart';
import 'package:beauty_salon/src/MainScreens/auth/signUp.dart';
import 'package:beauty_salon/src/MainScreens/auth/widget/authBody.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/customMove.dart';
import 'package:beauty_salon/src/MainWidgets/register_secure_text_field.dart';
import 'package:beauty_salon/src/MainWidgets/register_text_field.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';

import '../../../common.dart';
import '../mainPage.dart';
import 'forgetPassword.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    bool isKeyboardShowing = MediaQuery.of(context).viewInsets.vertical > 0;
    return AuthBody(
      authChild: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: !isKeyboardShowing
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              CustomMoveList(
                data: [
                  SizedBox(height: isKeyboardShowing ? 140 : 10),
                  const Text("تسجيل الدخول",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'DINNextLTW232Medium',
                        color: Color(0xff202020),
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.normal,
                        letterSpacing: 0.528,
                      )
                  ),
                  const SizedBox(height: 20),
                  Visibility(
                    visible: !isKeyboardShowing,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 120,
                          child: Image.asset("assets/images/logo.png")),
                    ),
                  ),

                  const SizedBox(height: 30),
                  RegisterTextField(
                      hint: "البريد الالكترونى",
                      onChange: (v) {},
                      textStyle: TextStyle(color: labColor),
                      type: TextInputType.emailAddress),
                  const SizedBox(height: 20),
                  RegisterSecureTextField(onChange: (v) {}, label: "كلمة السر"),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomBtn(
                        text: "تسجيل دخول",
                        onTap: () => push(MainPage()),
                        txtColor: Theme.of(context).accentColor.withOpacity(1),
                        color: Colors.white,
                        padding: EdgeInsets.only(
                            top: 10, right: 30, left: 30, bottom: 10),
                      ),
                      InkWell(
                        onTap: () => push(ForgetPassword()),
                        child: Padding(
                          padding: const EdgeInsets.only(right: 30.0),
                          child: Text(
                            "هل نسيت كلمة السر ؟",
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20),
                  InkWell(
                    onTap: () => push(SignUpScreen()),
                    child: Text(
                      "انشاء حساب",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
