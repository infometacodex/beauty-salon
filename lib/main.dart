import 'package:beauty_salon/src/app.dart';
import 'package:beauty_salon/src/modle/auth/userModle.dart';
import 'package:flutter/material.dart';
import 'src/Repository/networkUtlis.dart';

void logError(String code, String message) =>
    print('Error: $code\nError Message: $message');
final GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

void main() {
  NetworkUtil.userModel = UserModle(success: false, data: [
    User(
        accessToken: null,
        email: "ali@gmail.com",
        fullName: "User",
        id: 1,
        phone: "01555515151")
  ]);
  runApp(MyApp());
}
