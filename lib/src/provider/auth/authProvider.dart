import 'dart:convert';
import 'dart:io';
import 'package:beauty_salon/src/MainScreens/auth/selectkuafirTypeScreen.dart';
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
  UserModel userModel;
  NetworkUtil _utils = new NetworkUtil();

  String email;
  String password;
  String phone;
  String name;
  String passwordConfirmation;
  File image;

  login() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("login_app",
        body: FormData.fromMap({"user_email": email, "user_pass": password}));

    if (response.statusCode == 200) {
      userModel = UserModel.fromJson(response.data);
      if (userModel.success == 1) {
        print("login sucsseful");
        SharedPreferences _prefs = await SharedPreferences.getInstance();
        _prefs.setString("userData", json.encode(userModel.toJson()));
        NetworkUtil.userModel = userModel;
        print("User Data" + _prefs.get("userData"));
        CustomProgressDialog().hidePr();
        pushAndRemoveUntil(selectkuafirTypeScreen());
      } else {
        print("error login");
        CustomAlert().toast(title: userModel.message);
        CustomProgressDialog().hidePr();
      }
    } else {
      print("error login");
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModel.message);
    }
  }
  forgetPassword() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("ForgetPass",
        body: FormData.fromMap({
          "user_email": email
        }));

    if (response.statusCode == 200) {
      print("change_pass sucsseful");
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModel.message);
    } else {
      print("change_pass login");
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModel.message);
    }
  }
  singUp() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("register",
        body: FormData.fromMap({
          "user_phone": phone,
          "user_pass": password,
          "user_name": name,
          "user_email": email,
          "m_image":  image == null ? null : await MultipartFile.fromFile(image.path)
        }));
    userModel = UserModel.fromJson(response.data);
    if (response.statusCode == 200) {
      if (userModel.success == 1) {
        SharedPreferences _prefs = await SharedPreferences.getInstance();
        _prefs.setString("userData", json.encode(userModel.toJson()));
        NetworkUtil.userModel = userModel;
        print("User Data" + _prefs.get("userData"));
        CustomProgressDialog().hidePr();
        pushAndRemoveUntil(selectkuafirTypeScreen());
      } else {
        CustomProgressDialog().hidePr();
        CustomAlert().toast(title: userModel.message);
      }
    } else {
      print("error login");
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModel.message);
    }
  }



  String editName = NetworkUtil.userModel.member.userName,
      editEmail = NetworkUtil.userModel.member.userEmail;
  editUserData() async {
    CustomProgressDialog().showProgressDialog();
    Response response = await _utils.post("edit_profile",
        body: FormData.fromMap({"full_name": editName, "email": editEmail}));

    if (response.statusCode == 200) {
      print("edit_profile sucsseful");
      CustomProgressDialog().hidePr();
      if (response.data["success"]) {
        NetworkUtil.userModel.member.userName = editName;
        NetworkUtil.userModel.member.userEmail = editEmail;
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
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
    } else {
      print("change_phone login");
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModel.message);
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
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModel.message);
    } else {
      print("change_pass login");
      userModel = UserModel.fromJson(response.data);
      CustomProgressDialog().hidePr();
      CustomAlert().toast(title: userModel.message);
    }
  }
}
