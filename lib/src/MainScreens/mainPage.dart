import 'package:beauty_salon/src/MainWidgets/app_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'Home/homeScreen.dart';
import 'Profile/profileScreen.dart';
import 'chance/chanceScreen.dart';
import 'drawerWidget.dart';
import 'favorite/favoriteScreen.dart';
import 'more/moreScreen.dart';

class MainPage extends StatefulWidget {
  final int index;
  MainPage({this.index});
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>
    with SingleTickerProviderStateMixin {
  var _bottomNavIndex = 4;

  List<Widget> widgets = [
    MoreScreen(),
    ProfileScreen(),
    ChanceScreen(),
    FavoriteScreen(),
    HomeScreen()
  ];

  void selectedpage() {
    if (widget.index != null) {
      setState(() => _bottomNavIndex = widget.index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: false,
      endDrawer: Drawer(child: DrawerScreen()),
      body: widgets[_bottomNavIndex],
      floatingActionButton: InkWell(
        onTap: () => setState(() => _bottomNavIndex = 2),
        child: Container(
          height: 50,
          width: 50,
          child: SvgPicture.asset("assets/icon/homeAction.svg"),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AppBottomBar(
        onTap: (v) => setState(() => _bottomNavIndex = v),
        inx: _bottomNavIndex,
      ),
    );
  }
}
