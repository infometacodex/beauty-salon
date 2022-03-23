import 'package:beauty_salon/src/MainScreens/home/widget/homeHoryCard.dart';
import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:flutter/material.dart';
import 'createProduct.dart';
import 'widget/homeCategories.dart';
import 'widget/homeSearchWidget.dart';
import 'widget/homeVerticalCard.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color.fromRGBO(229, 240, 245, 1),
        resizeToAvoidBottomInset: false,
        floatingActionButton: FloatingActionButton(
            backgroundColor: Theme.of(context).primaryColor,
            onPressed: () => push(CreateProduct()),
            child: Icon(Icons.add, color: Colors.white)),
        body: Padding(
          padding: const EdgeInsets.only(right: 15.0, left: 15, top: 10),
          child: ListView(
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(100)),
                            child: CustomImageNetwork(
                                image:
                                    "https://upload.wikimedia.org/wikipedia/commons/a/a0/Andrzej_Person_Kancelaria_Senatu.jpg")),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("ابحث عن عقار",
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                  color: Theme.of(context).accentColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold)),
                          Text(
                            "او اضف العقار الخاص بك",
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                fontSize: 20,
                                color: Theme.of(context).primaryColor),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  HomeSearchWidget()
                ],
              ),
              SizedBox(height: 10),
              HmeCategories(),
              SizedBox(height: 10),
              Text(
                "الأكثر مشاهدة",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 2,
                  itemBuilder: (c, index) => Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: HomeHoriCard(),
                      )),
              SizedBox(height: 10),
              Text(
                "المضاف حديثا",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Container(
                height: 250,
                child: ListView.builder(
                    reverse: true,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (c, index) => HomeVerticalCard()),
              ),
              SizedBox(height: 60)
            ],
          ),
        ),
      ),
    );
  }
}
