import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/custom_progress_dialog.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:beauty_salon/src/modle/genral/aboutModle.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';


class AboutProvider extends ChangeNotifier {
  NetworkUtil _util = new NetworkUtil();
  int itemSelect = 1;
  AboutModle aboutModle;

  aboutApp() async {
    Response res = await _util.get("Api/getAppinfo");
    if (res.statusCode == 200) {
      print("getAppinfo success");
      aboutModle = AboutModle.fromJson(res.data);
      print("jhgfd"+ aboutModle.appInfo.aboutApp);
      return AboutModle.fromJson(res.data);
    } else {
      print("getAppinfo error");
      aboutModle = AboutModle.fromJson(res.data);
      return AboutModle.fromJson(res.data);
    }
  }
  // terms() async {
  //   Response res = await _util.get("about_section/Terms");
  //   if (res.statusCode == 200) {
  //     print("Terms success");
  //
  //     aboutModle = AboutModle.fromJson(res.data);
  //     return AboutModle.fromJson(res.data);
  //   } else {
  //     print("Terms error");
  //     aboutModle = AboutModle.fromJson(res.data);
  //     return AboutModle.fromJson(res.data);
  //   }
  // }


  // String name, phone, email, msg;
  // contactUs() async {
  //   CustomProgressDialog().showProgressDialog();
  //   Response res = await _util.post("contact_us",
  //       body: FormData.fromMap(
  //           {"name": name, "phone": phone, "email": email, "msg": msg}));
  //   if (res.statusCode == 200) {
  //     CustomProgressDialog().hidePr();
  //     print("contact_us success");
  //     aboutModle = AboutModle.fromJson(res.data);
  //     CustomAlert().toast(title: aboutModle.message);
  //     return AboutModle.fromJson(res.data);
  //   } else {
  //     CustomProgressDialog().hidePr();
  //     print("contact_us error");
  //     aboutModle = AboutModle.fromJson(res.data);
  //     return AboutModle.fromJson(res.data);
  //   }
  // }
}
