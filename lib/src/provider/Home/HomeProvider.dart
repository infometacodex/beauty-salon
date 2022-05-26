import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/custom_progress_dialog.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:beauty_salon/src/modle/Home/AllBarbersModel.dart';
import 'package:beauty_salon/src/modle/auth/userModle.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  NetworkUtil _util = new NetworkUtil();

  AllBarbersModel allBarbersModel;
  allBarbersAPI() async {
    Response res = await _util.get("get_all_barbers");
    if (res.statusCode == 200) {
      print("allBarbersAPI success");
      allBarbersModel = AllBarbersModel.fromJson(res.data);
      return AllBarbersModel.fromJson(res.data);
    } else {
      print("allBarbersAPI error");
      allBarbersModel = AllBarbersModel.fromJson(res.data);
      return AllBarbersModel.fromJson(res.data);
    }
  }

  ContactUsModel contactUsModel;
  addRateApi(String storeId,String userId,String rate) async {
    CustomProgressDialog().showProgressDialog();
    Response res = await _util.post("add_rate",
        body: FormData.fromMap(
            {"user_id_fk": storeId,"store_id_fk": userId, "rate": rate,}));
    if (res.statusCode == 200) {
      CustomProgressDialog().hidePr();
      print("add_rate success");
      contactUsModel = ContactUsModel.fromJson(res.data);
      CustomAlert().toast(title: contactUsModel.message);
      return ContactUsModel.fromJson(res.data);
    } else {
      CustomProgressDialog().hidePr();
      print("add_rate error");
      contactUsModel = ContactUsModel.fromJson(res.data);
      return ContactUsModel.fromJson(res.data);
    }
  }

}
