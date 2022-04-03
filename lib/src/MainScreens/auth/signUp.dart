import 'package:beauty_salon/src/MainWidgets/customMove.dart';
import 'package:flutter/material.dart';
import 'package:beauty_salon/src/MainScreens/auth/login.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/register_secure_text_field.dart';
import 'package:beauty_salon/src/MainWidgets/register_text_field.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:beauty_salon/src/MainWidgets/customMove.dart';
import 'package:beauty_salon/src/MainWidgets/terms_dialog.dart';
import 'package:flutter/widgets.dart';
import '../../../common.dart';
import '../mainPage.dart';
import 'widget/authBody.dart';

class SignUpScreen extends StatefulWidget {
  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _accept = false;
  @override
  Widget build(BuildContext context) {
    // bool isKeyboardShowing = MediaQuery.of(context).viewInsets.vertical > 0;
    return AuthBody(
      resize: true,
      authChild: SingleChildScrollView(
        child: Column(
          // mainAxisAlignment: !isKeyboardShowing
          //     ? MainAxisAlignment.center
          //     : MainAxisAlignment.start,
          children: [
            CustomMoveList(data: [
              const SizedBox(height: 150),
              const Text("تسجيل حساب جديد",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232Bold',
                    color: Color(0xff202020),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.528,
                  ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              Visibility(
                // visible: !isKeyboardShowing,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                      height: 110,
                      child: Image.asset("assets/images/logo.png")),
                ),
              ),
              // SizedBox(height: isKeyboardShowing ? 140 : 10),
              const SizedBox(height: 30),
              RegisterTextField(
                  hint: "الاسم",
                  onChange: (v) {},
                  textStyle: const TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff8a8a8a),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.person,color: Color(0xff8a8a8a),),
                  type: TextInputType.text),
              const  SizedBox(height: 20),
              RegisterTextField(
                  hint: "رقم الجوال",
                  onChange: (v) {},
                  fillColor: Colors.white,
                  textStyle: const TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff8a8a8a),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                  ),                  prefixIcon: const Icon(Icons.phone_in_talk,color: Color(0xff8a8a8a),),
                  type: TextInputType.phone),
              const SizedBox(height: 20),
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
              RegisterSecureTextField(
                  onChange: (v) {},
                  label: "كلمة السر",
                fillColor: Colors.white,
                textStyle: const TextStyle(
                  fontFamily: 'DINNextLTW232',
                  color: Color(0xff8a8a8a),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.normal,
                ),
              ),
              const SizedBox(height: 20),
              RegisterSecureTextField(
                  onChange: (v) {},
                  label: "تأكيد كلمة السر",
                fillColor: Colors.white,
                textStyle: const TextStyle(
                  fontFamily: 'DINNextLTW232',
                  color: Color(0xff8a8a8a),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.normal,
                ),
              ),
              const SizedBox(height: 10),
              Theme(
                data: ThemeData(
                    unselectedWidgetColor: Color.fromRGBO(142, 185, 35, 1)),
                child: CheckboxListTile(
                  value: _accept,
                  onChanged: (value) {
                    setState(() {
                      _accept = !_accept;
                    });
                  },
                  activeColor: Theme.of(context).primaryColor,
                  checkColor: Colors.white,
                  dense: true,
                  title: InkWell(
                    onTap: () => TermsDialog().show(),
                    child: Text(
                      'اوافق على الشروط والأحكام',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              CustomBtn(
                text: "انشاء حساب",
                // onTap: () => push(MainPage()),
                onTap: () {
                  if (_accept) {
                    push(MainPage());
                  } else {
                    CustomAlert()
                        .toast(title: "يجب الموافقة علي الشروط والاحكام");
                  }
                },
                txtColor: Theme.of(context).accentColor.withOpacity(1),
                color: Colors.white,
                padding:
                    EdgeInsets.only(top: 10, right: 30, left: 30, bottom: 10),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: ()=>push(LoginScreen()),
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
            ])
          ],
        ),
      ),
    );
  }
}
