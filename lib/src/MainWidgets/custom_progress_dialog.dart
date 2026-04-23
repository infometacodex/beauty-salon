import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../main.dart';

class CustomProgressDialog {
  static bool _isShown = false;

  void showProgressDialog() {
    if (_isShown) return;
    _isShown = true;
    showDialog(
      context: navigator.currentContext!,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SpinKitThreeBounce(
                  color: Theme.of(context).primaryColor,
                  size: 25,
                ),
                SizedBox(height: 15),
                Text(
                  'يرجى الانتظار',
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 15.0,
                    fontFamily: 'cairo',
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void hidePr() {
    if (_isShown) {
      Navigator.pop(navigator.currentContext!);
      _isShown = false;
    }
  }
}
