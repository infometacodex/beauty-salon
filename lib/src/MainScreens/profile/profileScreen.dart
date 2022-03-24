import 'package:beauty_salon/src/MainScreens/auth/login.dart';
import 'package:beauty_salon/src/MainWidgets/customMove.dart';
import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'internal/aboutUS.dart';
import 'internal/contactUs.dart';
import 'internal/editProfile.dart';
import 'internal/myProducts.dart';
import 'internal/terms.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(229, 240, 245, 1),
      appBar: AppBar(
        title: Text("",
            style: TextStyle(
                color: Theme.of(context).accentColor,
                fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: null,
      ),
      // body: ListView(
      //   children: [
      //     SizedBox(
      //       height: 20,
      //     ),
      //     Column(
      //       children: [
      //         ClipRRect(
      //           borderRadius: BorderRadius.circular(100),
      //           child: Container(
      //               height: 70,
      //               width: 70,
      //               decoration: BoxDecoration(
      //                   color: Colors.black,
      //                   borderRadius: BorderRadius.circular(100)),
      //               child: CustomImageNetwork(
      //                   image:
      //                       "https://upload.wikimedia.org/wikipedia/commons/a/a0/Andrzej_Person_Kancelaria_Senatu.jpg")),
      //         ),
      //         SizedBox(height: 10),
      //         Text("محمد",
      //             style: TextStyle(
      //                 fontSize: 17,
      //                 fontWeight: FontWeight.bold,
      //                 color: Theme.of(context).accentColor)),
      //         // Row(
      //         //   mainAxisAlignment: MainAxisAlignment.center,
      //         //   children: [
      //         //     Icon(Icons.edit_road_outlined, size: 15),
      //         //     SizedBox(width: 10),
      //         //     Text("تغيير الصورة الشخصية", style: TextStyle(fontSize: 12))
      //         //   ],
      //         // )
      //       ],
      //     ),
      //     SizedBox(height: 20),
      //     CustomMoveList(
      //       data: [
      //         profileBtn(
      //             title: "حسابى",
      //             icon: Icons.person,
      //             ontap: () => push(EditProfile())),
      //         profileBtn(
      //             title: "عقاراتي",
      //             icon: Icons.home_work_outlined,
      //             ontap: () => push(MyProducts())),
      //         profileBtn(
      //             title: "عن التطبيق",
      //             icon: Icons.account_balance_outlined,
      //             ontap: () => push(AboutUs())),
      //         profileBtn(
      //             title: "الشروط والاحكام",
      //             icon: Icons.security,
      //             ontap: () => push(Terms())),
      //         profileBtn(
      //             title: "تواصل معنا",
      //             icon: Icons.call,
      //             ontap: () => push(ContactUs())),
      //         InkWell(
      //           onTap: () async {
      //             SharedPreferences _pref =
      //                 await SharedPreferences.getInstance();
      //             _pref.clear();
      //             pushAndRemoveUntil(LoginScreen());
      //           },
      //           child: Padding(
      //             padding: const EdgeInsets.only(top: 15.0, right: 20),
      //             child: Row(
      //               mainAxisAlignment: MainAxisAlignment.end,
      //               children: [
      //                 Text(
      //                   "تسجيل الخروج",
      //                   style: TextStyle(
      //                       color: Colors.red,
      //                       fontSize: 16,
      //                       fontWeight: FontWeight.bold),
      //                 ),
      //                 Directionality(
      //                   textDirection: TextDirection.ltr,
      //                   child: Padding(
      //                     padding: const EdgeInsets.only(left: 8.0),
      //                     child: Icon(
      //                       FontAwesomeIcons.signOutAlt,
      //                       color: Colors.red,
      //                     ),
      //                   ),
      //                 )
      //               ],
      //             ),
      //           ),
      //         ),
      //         SizedBox(height: 20)
      //       ],
      //     )
      //   ],
      // ),
    );
  }

  Widget profileBtn(
      {Function ontap, String title, IconData icon, bool visable}) {
    return Visibility(
      visible: visable ?? true,
      child: Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: InkWell(
          onTap: ontap,
          child: Container(
            padding:
                const EdgeInsets.only(top: 8.0, left: 8, right: 20, bottom: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              textDirection: TextDirection.rtl,
              children: [
                Icon(icon, color: Theme.of(context).primaryColor),
                SizedBox(width: 22),
                Text(
                  title,
                  style: TextStyle(fontSize: 14),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
