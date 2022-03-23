import 'dart:ui';

import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth/login.dart';
import 'chance/buildingChance.dart';
import 'home/createProduct.dart';
import 'home/widget/search.dart';
import 'profile/internal/aboutUS.dart';
import 'profile/internal/contactUs.dart';
import 'profile/internal/editProfile.dart';
import 'profile/internal/terms.dart';

class DrawerScreen extends StatefulWidget {
  @override
  _DrawerScreenState createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Image.asset(
            "assets/images/background.png",
            fit: BoxFit.fill,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
          ),
          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 5.0,
              sigmaY: 5.0,
            ),
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                  color: Theme.of(context).accentColor.withOpacity(0.7)),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100)),
                    child: CustomImageNetwork(
                        image:
                            "https://upload.wikimedia.org/wikipedia/commons/a/a0/Andrzej_Person_Kancelaria_Senatu.jpg")),
              ),
              SizedBox(height: 7),
              Text(
                "${NetworkUtil.userModel.data[0].fullName}",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 40),
              Expanded(
                  child: ListView(
                physics: ScrollPhysics(),
                shrinkWrap: true,
                children: [
                  drawerItem(
                      "الصفحة الشخصية", Icons.person, () => push(EditProfile()),
                      visable:
                          NetworkUtil.userModel.data[0].accessToken != null),
                  drawerItem("بحث متقدم", Icons.search, () {
                    Navigator.pop(context);
                    SearchBottomSheet().show(context: context);
                  }),
                  drawerItem("اضافة عقار", Icons.add, ()=>push(CreateProduct())),
                  drawerItem("فرصة", null, () => push(BuildingChance())),
                  drawerItem("تواصل معانا", Icons.question_answer,
                      () => push(ContactUs())),
                  drawerItem("من نحن", FontAwesomeIcons.question,
                      () => push(AboutUs())),
                  drawerItem(
                      "الشروط والاحكام", Icons.security, () => push(Terms())),
                  drawerItem("تسجيل الخروج", FontAwesomeIcons.signInAlt,
                      () async {
                    SharedPreferences _pref =
                        await SharedPreferences.getInstance();
                    _pref.clear();
                    pushAndRemoveUntil(LoginScreen());
                  },
                      visable:
                          NetworkUtil.userModel.data[0].accessToken != null),
                  drawerItem("تسجيل الدخول", FontAwesomeIcons.signInAlt,
                      () => pushAndRemoveUntil(LoginScreen()),
                      visable:
                          NetworkUtil.userModel.data[0].accessToken == null),
                ],
              ))
            ],
          )
        ],
      ),
    );
  }

  Widget drawerItem(String title, IconData icon, Function onTap,
          {bool visable}) =>
      Visibility(
        visible: visable ?? true,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(title,
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                SizedBox(width: 10),
                icon != null
                    ? Icon(icon, color: Colors.white)
                    : SvgPicture.asset(
                        "assets/icon/homeAction.svg",
                        height: 30,
                      ),
              ],
            ),
          ),
        ),
      );
}
