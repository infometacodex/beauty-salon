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
    bool isKeyboardShowing = MediaQuery.of(context).viewInsets.vertical > 0;
    return AuthBody(
      resize: true,
      authChild: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: !isKeyboardShowing
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          children: [
            CustomMoveList(data: [
              SizedBox(height: 30),
              Visibility(
                visible: !isKeyboardShowing,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/icon/logo.png"),
                ),
              ),
              SizedBox(height: isKeyboardShowing ? 40 : 60),
              Text(
                "انشاء حساب",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 23,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              RegisterTextField(
                  hint: "الاسم", onChange: (v) {}, type: TextInputType.text),
              SizedBox(height: 20),
              RegisterTextField(
                  hint: "البريد الالكترونى",
                  onChange: (v) {},
                  type: TextInputType.emailAddress),
              SizedBox(height: 20),
              RegisterTextField(
                  hint: "الهاتف", onChange: (v) {}, type: TextInputType.phone),
              SizedBox(height: 20),
              RegisterSecureTextField(onChange: (v) {}, label: "كلمة السر"),
              SizedBox(height: 20),
              RegisterSecureTextField(
                  onChange: (v) {}, label: "تأكيد كلمة السر"),
              SizedBox(height: 10),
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
