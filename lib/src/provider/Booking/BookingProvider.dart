import 'dart:convert';
import 'package:beauty_salon/common.dart';
import 'package:beauty_salon/src/MainScreens/DrawerScreen/my%20Reservations%20screens/MyReservationsScreens.dart';
import 'package:beauty_salon/src/MainScreens/mainPage.dart';
import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/custom_progress_dialog.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:beauty_salon/src/modle/Booking/AddOrderBodyModel.dart';
import 'package:beauty_salon/src/modle/Booking/AddOrderHomeModel.dart';
import 'package:beauty_salon/src/modle/Home/AllBarbersModel.dart';
import 'package:beauty_salon/src/modle/auth/userModle.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/src/public_ext.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http ;
import 'dart:convert'show json, jsonDecode;
import 'dart:async';

import '../../app.dart';

class BookingProvider extends ChangeNotifier {
  NetworkUtil _util = new NetworkUtil();

  String BarbersName;
  String selectedTimeVall;
  String selectedDateVall;
  String homeAddressVall;
  String discountCode;
  String Notes;
  String Phone =  NetworkUtil.userModel.member.userPhone;
  String NumberOfPeople = "1";
  String total = "0";
  final List<StoresService> serviceSelected = [];
  final List<ServiceDetail> serviceDetail = [];

  calculatTotalServicePrice() {
   var subTotal = 0.0;
    for (var i = 0; i < serviceSelected.length; i++) {
      subTotal = subTotal + double.parse(serviceSelected[i].servicePrice);
    }
   total = (subTotal * double.parse(NumberOfPeople)).toString();
    print("kjhjkl"+ total );
    notifyListeners();
  }

  Future<ErrorModel> storeOrderApi2(String store_id_fk ) async {
    AddOrderBodyModel bodys = AddOrderBodyModel();
    bodys.barberName = BarbersName;
    bodys.storeIdFk = store_id_fk;
    bodys.orderTime = selectedTimeVall;
    bodys.orderDate = selectedDateVall;
    bodys.customerId = NetworkUtil.userModel.member.userId;
    bodys.customerMob = Phone;
    bodys.customerName = NetworkUtil.userModel.member.userName;
    bodys.customerAddress = "NetworkUtil.userModel.member.userCity";
    bodys.numPersons = NumberOfPeople;
    bodys.typeVisit = "1";
    bodys.total = total;
    for (var i = 0; i < serviceSelected.length; i++) {
      ServiceDetail data = ServiceDetail();
      data.servicePrice = serviceSelected[i].servicePrice;
      data.serviceIdFk = serviceSelected[i].serviceIdFk;
      serviceDetail.add(data);
    }
    bodys.serviceDetails = serviceDetail;
    var body = json.encode(bodys.toJson());
    print("body"+ body);

    final response = await http.post(Uri.parse(AppConfig.MAIN_API_URL + "Api/add_order"),body:body,headers: {
      "Accept":"application/json",
      "content-type":"application/json",
      "lang": appContext.locale.languageCode,
      "type":NetworkUtil.KuafirTypeSelected,//1 as man  2 as women
    });

    if (response.statusCode == 200) {
      print("doooooooooooooooon");
      // push(MainPage());
      pop();
      BarbersName = null;
      selectedTimeVall = null;
      selectedDateVall = null;
      Phone = null;
      NumberOfPeople = null;
      total = "0";
      CustomAlert().toast(title: "تم الحجز بنجاح");

      return ErrorModel.fromJson(json.decode(response.body));
    } else {
      ErrorModel res = ErrorModel.fromJson(json.decode(response.body));
      throw Exception(res.message);
    }
  }
  Future<ErrorModel> addOrderToHomeApi(String store_id_fk ) async {
    AddOrderHomeModel bodys = AddOrderHomeModel();
    bodys.barberName = BarbersName;
    bodys.storeIdFk = store_id_fk;
    bodys.orderTime = selectedTimeVall;
    bodys.orderDate = selectedDateVall;
    bodys.customerId = NetworkUtil.userModel.member.userId;
    bodys.customerMob = Phone;
    bodys.customerName = NetworkUtil.userModel.member.userName;
    bodys.customerAddress = homeAddressVall;
    bodys.numPersons = NumberOfPeople;
    bodys.promoCodeFk = discountCode;
    bodys.terms = "1";
    bodys.total = total;
    for (var i = 0; i < serviceSelected.length; i++) {
      ServiceDetail data = ServiceDetail();
      data.servicePrice = serviceSelected[i].servicePrice;
      data.serviceIdFk = serviceSelected[i].serviceIdFk;
      serviceDetail.add(data);
    }
    bodys.serviceDetails = serviceDetail;
    var body = json.encode(bodys.toJson());
    print("body"+ body);

    final response = await http.post(Uri.parse(AppConfig.MAIN_API_URL + "Api/add_order_home"),body:body,headers: {
      "Accept":"application/json",
      "content-type":"application/json",
      "lang": appContext.locale.languageCode,
      "type":NetworkUtil.KuafirTypeSelected//1 as man  2 as women
    });

    if (response.statusCode == 200) {
      print("doooooooooooooooon");
      push(MainPage());
      // pop();
      BarbersName = null;
      selectedTimeVall = null;
      selectedDateVall = null;
      Phone = null;
      NumberOfPeople = null;
      total = "0";
      homeAddressVall = null;
      discountCode = null;
      Notes = null;
      CustomAlert().toast(title: "تم الحجز بنجاح");

      return ErrorModel.fromJson(json.decode(response.body));
    } else {
      ErrorModel res = ErrorModel.fromJson(json.decode(response.body));
      throw Exception(res.message);
    }
  }
  // ErrorModel errorModel;
  // storeOrderApi(String store_id_fk) async {
  //
  //   for (var i = 0; i < serviceSelected.length; i++) {
  //     ServiceDetail00 data = ServiceDetail00();
  //     data.servicePrice = serviceSelected[i].servicePrice;
  //     data.serviceIdFk = serviceSelected[i].serviceIdFk;
  //     serviceDetail.add(data);
  //   }
  //   print("kjhgf"+serviceDetail.toString());
  //   CustomProgressDialog().showProgressDialog();
  //   Response res = await _util.post("Api/add_order",
  //       body: FormData.fromMap(
  //           {"store_id_fk": store_id_fk,
  //             "order_time": selectedTimeVall,
  //             "order_date": selectedDateVall,
  //             "customer_id": NetworkUtil.userModel.member.userId,
  //             "customer_mob": Phone,
  //             "customer_name": NetworkUtil.userModel.member.userName,
  //             "customer_address": NetworkUtil.userModel.member.userCity == null ? "" : NetworkUtil.userModel.member.userCity,
  //             "num_persons": NumberOfPeople,
  //             "type_visit": "1",
  //             "total":total,
  //             "service_details": serviceDetail
  //           }));
  //   if (res.statusCode == 200) {
  //     CustomProgressDialog().hidePr();
  //     print("storeOrder success");
  //     errorModel = ErrorModel.fromJson(res.data);
  //     print("storeOrder " + errorModel.message.toString());
  //
  //     CustomAlert().toast(title: "تم الحجز بنجاح");
  //     pop();
  //      BarbersName = null;
  //      selectedTimeVall = null;
  //      selectedDateVall = null;
  //      Phone = null;
  //      NumberOfPeople = null;
  //      total = null;
  //     // push(MyReservationsScreens());
  //     // return ErrorModel.fromJson(res.data);
  //   } else {
  //     CustomProgressDialog().hidePr();
  //     print("storeOrder error");
  //     errorModel = ErrorModel.fromJson(res.data);
  //     // return ErrorModel.fromJson(res.data);
  //   }
  // }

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


}
