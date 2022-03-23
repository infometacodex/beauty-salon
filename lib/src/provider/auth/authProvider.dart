import 'dart:convert';

import 'package:beauty_salon/src/MainScreens/mainPage.dart';
import 'package:beauty_salon/src/MainWidgets/custom_alert.dart';
import 'package:beauty_salon/src/MainWidgets/custom_progress_dialog.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:beauty_salon/src/modle/auth/userModle.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  UserModle userModle;
  NetworkUtil _utils = new NetworkUtil();
  String phone;
  String password;
  String fullName;
  String passwordConfirmation;
  String email;

  login() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("login",
        body: FormData.fromMap({"phone": phone, "password": password}));

    if (response.statusCode == 200) {
      userModle = UserModle.fromJson(response.data);
      if (userModle.success) {
        print("login sucsseful");
        SharedPreferences _prefs = await SharedPreferences.getInstance();
        _prefs.setString("userData", json.encode(userModle.toJson()));
        NetworkUtil.userModel = userModle;
        print("User Data" + _prefs.get("userData"));
        CustomProgressDialog().hidePr();
        pushAndRemoveUntil(MainPage());
      } else {
        print("error login");
        CustomAlert().toast(title: userModle.message);
        CustomProgressDialog().hidePr();
      }
    } else {
      print("error login");
      userModle = UserModle.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModle.message);
    }
  }

  singUp() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("register",
        body: FormData.fromMap({
          "phone": phone,
          "password": password,
          "full_name": fullName,
          "password_confirmation": passwordConfirmation,
          "email": email
        }));
    userModle = UserModle.fromJson(response.data);
    if (response.statusCode == 200) {
      if (userModle.success) {
        SharedPreferences _prefs = await SharedPreferences.getInstance();
        _prefs.setString("userData", json.encode(userModle.toJson()));
        NetworkUtil.userModel = userModle;
        print("User Data" + _prefs.get("userData"));
        CustomProgressDialog().hidePr();
        pushAndRemoveUntil(MainPage());
      } else {
        CustomProgressDialog().hidePr();
        CustomAlert().toast(title: userModle.message);
      }
    } else {
      print("error login");
      userModle = UserModle.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModle.message);
    }
  }

  String editName = NetworkUtil.userModel.data[0].fullName,
      editEmail = NetworkUtil.userModel.data[0].email;
  editUserData() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("edit_profile",
        body: FormData.fromMap({"full_name": editName, "email": editEmail}));

    if (response.statusCode == 200) {
      print("edit_profile sucsseful");
      CustomProgressDialog().hidePr();
      if (response.data["success"]) {
        NetworkUtil.userModel.data[0].fullName = editName;
        NetworkUtil.userModel.data[0].email = editEmail;
        SharedPreferences _prefs = await SharedPreferences.getInstance();
        _prefs.setString(
            "userData", json.encode(NetworkUtil.userModel.toJson()));
        print("edit_profile Data" + _prefs.get("userData"));
        pushAndRemoveUntil(MainPage(index: 0));
      } else {
        CustomAlert().toast(title: response.data["message"]);
      }
    } else {
      print("edit_profile login");
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: response.data["message"]);
    }
  }

  String newPhone;
  changePhone() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("change_phone",
        body: FormData.fromMap({"current_phone": phone, "phone": newPhone}));

    if (response.statusCode == 200) {
      print("change_phone sucsseful");
      userModle = UserModle.fromJson(response.data);
      CustomProgressDialog().hidePr();
    } else {
      print("change_phone login");
      userModle = UserModle.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModle.message);
    }
  }

  String oldPassword;
  changePassword() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("change_pass",
        body: FormData.fromMap({
          "current_password": oldPassword,
          "password": password,
          "password_confirmation": passwordConfirmation
        }));

    if (response.statusCode == 200) {
      print("change_pass sucsseful");
      userModle = UserModle.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModle.message);
    } else {
      print("change_pass login");
      userModle = UserModle.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModle.message);
    }
  }
}
