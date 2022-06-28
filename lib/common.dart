import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AppConfig {

  static const String MAIN_API_URL = "https://barbers.alatheer.site/";
  static const String MAIN_Image_URL = "https://barbers.alatheer.site/uploads/stores/";
  static const String MAIN_UserImage_URL = "https://barbers.alatheer.site/uploads/user/";
  static const String MAIN_Image_offer_URL = "https://barbers.alatheer.site/uploads/store_offers/";
  static const String MAIN_ImageServices_URL = "https://barbers.alatheer.site/uploads/sub_fe2at/";



  // static getKuafirTypeSelected() async {
  //   SharedPreferences _prefs = await SharedPreferences.getInstance();
  //   String KuafirTypeSelected = _prefs.getString('KuafirTypeSelected') ?? "1";
  //   return KuafirTypeSelected;
  // }
  // static saveKuafirTypeSelected(String KuafirTypeSelected) async {
  //   SharedPreferences _prefs = await SharedPreferences.getInstance();
  //   _prefs.setString('KuafirTypeSelected', KuafirTypeSelected);
  // }
//
  // static setHeader() {
  //   Map<String, String> header = {
  //     'Content-type': 'application/json',
  //     'Accept': 'application/json',
  //     // 'Authorization': "",
  //     'x-api-key': 'mwDA9w',
  //     'Content-Language': 'ar',
  //     'Content-Country': '1',
  //   };
  //   return header;
  // }
  //
  // static Widget noDataWidget() {
  //   return Padding(
  //     padding: const EdgeInsets.all(15),
  //     child: Center(
  //         child: Text('No data available.',
  //             style: TextStyle(
  //               fontSize: 16.0,
  //               fontWeight: FontWeight.bold,
  //               color: Color(0xFF415094),
  //             ))),
  //   );
  // }

}
final primaryColor = Color(0xFFD6246A);
final backgroundColor = Color(0xffe1ebf3);
final labColor = Color(0xff696969);
final accentColor = Color(0xff46095C);
final disActiveColor = Color(0xff757575);
final activeColor = Color(0xff46095C);
// final activeColor = Color(0xff429AE0);
