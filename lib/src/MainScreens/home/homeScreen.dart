import 'package:beauty_salon/src/MainScreens/home/widget/HomeOfferCard.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:flutter/material.dart';
import 'widget/homeSearchWidget.dart';
import 'widget/HomeTopRatedCard.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: false,
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(105.0),
            child: Stack(
              children: [
                Container(
                  child: Image.asset(
                    "assets/images/Rectangle 3703.png",
                    fit: BoxFit.fill,
                  ),
                ),
                const Positioned.fill(
              child: Padding(
                padding:  EdgeInsets.only(left: 20,right: 20,bottom: 30),
                child: Align(
                    alignment: Alignment.bottomCenter,
                    child:  Text("الرئيسية",
                      style: TextStyle(
                        fontFamily: 'DINNextLTW232',
                        color: Color(0xffffffff),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        fontStyle: FontStyle.normal,
                        letterSpacing: 0.528,
                      ),
                      textAlign: TextAlign.center,
                    )
                ),
              )),
                Positioned.fill(
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: InkWell(
                        onTap: (){Scaffold.of(context).openEndDrawer();},
                        child: Padding(
                          padding: EdgeInsets.only(left: 20,right: 20,bottom: 25),
                          child: Container(
                              width: 40,
                              height: 40,
                            child: Image.asset(
                              "assets/images/Group 717.png",
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),

                    )),
              ],
            )
          ),
        body: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: HomeSearchWidget(),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Top Rated",
                      style: TextStyle(
                        fontFamily: 'DINNextLTW232',
                        color: Color(0xff202020),
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.normal,
                        letterSpacing: 0.528,

                      )
                  ),
                   InkWell(
                     onTap: (){

                     },
                     child:const Text("view all",
                       style: TextStyle(
                         fontFamily: 'DINNextLTW232',
                         color: Color(0xff46095c),
                         fontSize: 15,
                         fontWeight: FontWeight.w500,
                         fontStyle: FontStyle.normal,
                         letterSpacing: 0.36,

                       )
                   )
                   ),
              ],),
            ),
            SizedBox(height: 10),
            Container(
              height: 250,
              child: ListView.builder(
                  reverse: true,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (c, index) => HomeTopRatedCard()),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Offers and discounts",
                      style: TextStyle(
                        fontFamily: 'DINNextLTW232',
                        color: Color(0xff202020),
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.normal,
                        letterSpacing: 0.528,

                      )
                  ),
                  InkWell(
                    onTap: (){

                    },
                    child:const Text("view all",
                        style: TextStyle(
                          fontFamily: 'DINNextLTW232',
                          color: Color(0xff46095c),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          fontStyle: FontStyle.normal,
                          letterSpacing: 0.36,

                        )
                    )
                  ),
                ],),
            ),
            Container(
              height: 150,
              child: ListView.builder(
                  reverse: true,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (c, index) => HomeOfferCard()),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
