import 'package:flutter/material.dart';
import 'package:beauty_salon/src/MainScreens/auth/widget/authBody.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/customMove.dart';
import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/register_text_field.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';

import 'login.dart';

class ForgetPassword extends StatelessWidget {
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
                  SizedBox(height: 20),
                  Visibility(
                    visible: !isKeyboardShowing,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset("assets/icon/logo.png"),
                    ),
                  ),
                  SizedBox(height: isKeyboardShowing ? 40 : 80),
                  Text(
                    "استعادة كلمه المرور",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 23,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 30),
                  RegisterTextField(
                      hint: "البريد الالكترونى",
                      onChange: (v) {},
                      type: TextInputType.emailAddress),
                  SizedBox(height: 20),
                  CustomBtn(
                    text: "ارسال",
                    onTap: () => CustomAlert().toast(
                        title: "تم ارسال كلمه المرور علي بريدك الالكتروني"),
                    txtColor: Theme.of(context).accentColor.withOpacity(1),
                    color: Colors.white,
                    padding: EdgeInsets.only(
                        top: 10, right: 30, left: 30, bottom: 10),
                  ),
                  SizedBox(height: 20),
                  InkWell(
                    onTap: () => push(LoginScreen()),
                    child: Text(
                      "تسجيل دخول",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15),
                    ),
                  ),
                  SizedBox(height: 20)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
