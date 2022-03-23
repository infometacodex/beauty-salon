import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../common.dart';

// ignore: must_be_immutable
class AppBottomBar extends StatefulWidget {
  final Function onTap;
  int inx;

  AppBottomBar({Key key, this.onTap, this.inx}) : super(key: key);
  @override
  _AppBottomBarState createState() => _AppBottomBarState();
}

class _AppBottomBarState extends State<AppBottomBar> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
          topRight: Radius.circular(0), topLeft: Radius.circular(0)),
      child: BottomNavigationBar(
          selectedLabelStyle: TextStyle(
            fontFamily: 'NotoSansBold',
            color: Color(0xff000000),
            fontSize: 11,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.normal,
          ),
          unselectedLabelStyle: TextStyle(
            fontFamily: 'NotoSansBold',
            color: Color(0xff000000),
            fontSize: 11,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.normal,
          ),
          unselectedIconTheme: IconThemeData(color: Colors.black),
          unselectedItemColor: Colors.black,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          currentIndex: widget.inx,
          elevation: 100,
          onTap: (index) {
            // if (index == 4) {
            //   Scaffold.of(context).openEndDrawer();
            //   return;
            // }
            setState(() => widget.inx = index);
            widget.onTap(index);
          },
          items: [
            BottomNavigationBarItem(
              label:  "Home",
              icon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset("assets/images/Icon awesome-home.svg", color: disActiveColor)),
              activeIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset("assets/images/Icon awesome-home.svg",
                    color: activeColor),
              ),
            ),
            BottomNavigationBarItem(
              label: "Favourite",
              icon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset("assets/images/Icon material-favorite-border.svg", color: disActiveColor),
              ),
              activeIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/images/Icon material-favorite-border.svg",
                  color: activeColor,
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: "Cart",
              icon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(null),
              ),
            ),
            BottomNavigationBarItem(
              label: "Messeges",
              icon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset("assets/images/Icon feather-bell.svg", color: disActiveColor),
              ),
              activeIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/images/Icon feather-bell.svg",
                  color: activeColor,
                ),
              ),
            ),
            BottomNavigationBarItem(
              label: "Profile",
              icon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset("assets/images/Icon ionic-md-person.svg", color: disActiveColor),
              ),
              activeIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/images/Icon ionic-md-person.svg",
                  color: activeColor,
                ),
              ),
            ),
          ]),
    );
  }
}

