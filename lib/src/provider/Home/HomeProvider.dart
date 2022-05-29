import 'package:beauty_salon/src/MainWidgets/app_loader.dart';
import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/custom_progress_dialog.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:beauty_salon/src/modle/Home/AllBarbersModel.dart';
import 'package:beauty_salon/src/modle/Home/SearchBarberModel.dart';
import 'package:beauty_salon/src/modle/auth/userModle.dart';
import 'package:beauty_salon/src/provider/GetServicesModel.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  NetworkUtil _util = new NetworkUtil();

  AllBarbersModel allBarbersModel;
  allBarbersAPI() async {
    Response res = await _util.get("Api/get_all_barbers");
    if (res.statusCode == 200) {
      print("allBarbersAPI success");
       allBarbersModel = AllBarbersModel.fromJson(res.data);
      return  allBarbersModel;
    } else {
      print("allBarbersAPI error");
      allBarbersModel = AllBarbersModel.fromJson(res.data);
      return allBarbersModel;
    }
  }

  ContactUsModel contactUsModel;
  addRateApi(String storeId,String userId,String rate) async {
    CustomProgressDialog().showProgressDialog();
    Response res = await _util.post("Api/add_rate",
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


  // SearchBarberModel searchBarberModel;
  // List<SearchBarberModel> searchBarberList = [];
  // searchBarberAPI(String searchWord,String serviceIdFk) async {
  //   searchBarberList = [];
  //   CustomProgressDialog().showProgressDialog();
  //   Response res = await _util.post("Api/search_barber",
  //       body: FormData.fromMap(
  //           {"search_word": searchWord,"service_id_fk": serviceIdFk,}));
  //   print("search_barber "+res.statusCode.toString());
  //   if (res.statusCode == 200) {
  //     CustomProgressDialog().hidePr();
  //     print("search_barber success");
  //     searchBarberModel = SearchBarberModel.fromJson(res.data);
  //     // searchBarberList = searchBarberModel as List<SearchBarberModel>;
  //     return searchBarberModel;
  //   } else {
  //     CustomProgressDialog().hidePr();
  //     print("search_barber error");
  //     searchBarberModel = SearchBarberModel.fromJson(res.data);
  //     return searchBarberModel;
  //   }
  // }



  GetServicesModel getServicesModel;
  getServicesAPI() async {
    Response res = await _util.get("Api/get_services");
    if (res.statusCode == 200) {
      print("get_services success");
      getServicesModel = GetServicesModel.fromJson(res.data);
      return GetServicesModel.fromJson(res.data);
    } else {
      print("get_services error");
      getServicesModel = GetServicesModel.fromJson(res.data);
      return GetServicesModel.fromJson(res.data);
    }
  }
}
