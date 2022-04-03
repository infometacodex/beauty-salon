import 'package:flutter/material.dart';
import 'package:beauty_salon/src/MainScreens/auth/widget/authBody.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/customMove.dart';
import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/register_text_field.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';

import '../../../common.dart';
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
                  const SizedBox(height: 20),
                  Visibility(
                    visible: !isKeyboardShowing,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                          height: 240,
                          child: Image.asset("assets/images/mailIllustration.png",fit: BoxFit.fill,)),
                    ),
                  ),
                  SizedBox(height: isKeyboardShowing ? 160 : 40),
                  const  Text("ادخل بريدك الإلكتروني",
                      style: TextStyle(
                        fontFamily: 'DINNextLTW232',
                        color: Color(0xff202020),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.normal,
                        letterSpacing: 0.408,
                      ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  const Text("لنساعدك على تغيير كلمة المرور",
                    style: TextStyle(
                      fontFamily: 'DINNextLTW232',
                      color: Color(0xff202020),
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      letterSpacing: 0.408,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  RegisterTextField(
                      hint: "البريد الالكترونى",
                      onChange: (v) {},
                      fillColor: Colors.white,
                      textStyle: const TextStyle(
                        fontFamily: 'DINNextLTW232',
                        color: Color(0xff8a8a8a),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                      ),
                      prefixIcon: const Icon(Icons.mail,color: Color(0xff8a8a8a),),
                      type: TextInputType.emailAddress),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: () => CustomAlert().toast(
                        title: "تم ارسال كلمه المرور علي بريدك الالكتروني"),
                    child:  Padding(
                      padding: const EdgeInsets.only(
                          top: 10, right: 30, left: 30, bottom: 10),
                      child: Container(
                        height: 50,
                        decoration:  BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xffd6246a),
                                Color(0xff46095c) ],
                              stops: [0, 1],
                              begin: Alignment(-1.00, -0.09),
                              end: Alignment(1.00, 0.09),
                              // angle: 95,
                              // scale: undefined,
                            )),
                        child: const Center(
                          child:  Text("استمرار",
                              style: TextStyle(
                                fontFamily: 'DINNextLTW232',
                                color: Color(0xffffffff),
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                fontStyle: FontStyle.normal,
                              )
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: () => push(LoginScreen()),
                    child: const Text(
                      "تسجيل دخول",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 19,
                          fontFamily: 'DINNextLTW232Bold',
                          color: Color(0xff202020),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 20)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
