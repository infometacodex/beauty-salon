import 'dart:convert';

import 'package:beauty_salon/src/Repository/lang/language_screen.dart';
import 'package:beauty_salon/src/app.dart';
import 'package:beauty_salon/src/modle/auth/userModle.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'src/Repository/networkUtlis.dart';

void logError(String code, String message) =>
    print('Error: $code\nError Message: $message');
final GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  SharedPreferences _prefs = await SharedPreferences.getInstance();
  String data = _prefs.getString("userData");
  String selectLang = _prefs.getString('selectLang');
  print(data);
  print(selectLang);
  if (selectLang != null) {
    NetworkUtil.selectedLang = true;
  } else {
    NetworkUtil.selectedLang = false;
  }
  // if (data != null) {
  //   NetworkUtil.userModel = UserModle.fromJson(json.decode(data));
  //   print(" user data ${NetworkUtil.userModel.data} done");
  //   // print(" token ${NetworkUtil.userModel.data.token} done");
  // } else {
  //   // NetworkUtil.userModel = UserModle(status: false, message: "", data: User(
  //   //     firstName:"",lastName: "", email:"", phone:"", address:"", active:null, countryId: null, type: null ,token: null,avatar:null
  //   // ));
  //
  // }


  NetworkUtil.userModel = UserModle(success: false, data: [
    User(
        accessToken: null,
        email: "ali@gmail.com",
        fullName: "User",
        id: 1,
        phone: "01555515151")
  ]);

  runApp(
    EasyLocalization(
        supportedLocales: supportedLocales,
        path: 'assets/langs',
// if device language not supported
        fallbackLocale: supportedLocales[0],
        saveLocale: true,
        useOnlyLangCode: true,
        child: MyApp()),
  );
}
