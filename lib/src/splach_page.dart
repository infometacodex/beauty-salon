import 'dart:async';
import 'package:flutter/material.dart';
import 'MainScreens/auth/login.dart';
import 'MainScreens/mainPage.dart';
import 'Repository/networkUtlis.dart';

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  Animation _animation;
  AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: Duration(seconds: 3));
    _animation = Tween(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.ease));

    _animation.addListener(() {
      setState(() {});
    });
    _animation.addStatusListener((state) {
      if (state == AnimationStatus.completed) {
        navigationPage();
      }
    });

    _animationController.forward();

  }

  Future navigationPage() async {
    // SharedPreferences Token =await SharedPreferences.getInstance();

   // Navigator.of(context).pushReplacement(MaterialPageRoute(
   //     builder: (context) =>
   //     Token.containsKey("token")?MainPage(index: 0):LoginScreen()));

    Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) =>
        NetworkUtil.userModel.data[0].accessToken != null ? MainPage(index: 0):LoginScreen()));

   // Navigator.of(context).pushReplacement(MaterialPageRoute(
   //     builder: (context) =>
   //         LoginScreen()));

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: Colors.white,
          child: Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                color: Colors.white,
                child:Center(
                  child:Padding(
                    padding: const EdgeInsets.only(left: 30,right: 30),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: 140,
                      child:Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                )
              ),
            ],
          )
        )

    );
  }

}
