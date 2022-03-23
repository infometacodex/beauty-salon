import 'package:beauty_salon/src/MainScreens/home/widget/homeHoryCard.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  @override
  _FavoriteScreenState createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("المفضلة",
              style: TextStyle(
                  color: Theme.of(context).accentColor,
                  fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor: Colors.white,
          leading: null,
        ),
        backgroundColor: Color.fromRGBO(229, 240, 245, 1),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView.builder(
              itemCount: 10,
              itemBuilder: (c, index) => Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: HomeHoriCard(fav: true),
                  )),
        ),
      ),
    );
  }
}
