import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:flutter/material.dart';

import '../categoryDetails.dart';

class HmeCategories extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<Cats> cats = [
      Cats(image: "assets/icon/ex/home.png", title: "شقة"),
      Cats(image: "assets/icon/ex/appartments.png", title: "عمارة"),
      Cats(image: "assets/icon/ex/shop.png", title: "محل"),
      Cats(image: "assets/icon/ex/villa.png", title: "فيلا"),
      Cats(image: "assets/icon/ex/region.png", title: "ارض")
    ];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: GridView.count(
          crossAxisCount: 3,
          childAspectRatio: 2,
          mainAxisSpacing: 1.0,
          crossAxisSpacing: 0.0,
          shrinkWrap: true,
          primary: false,
          physics: NeverScrollableScrollPhysics(),
          children: cats.map((Cats category) {
            return InkWell(
              onTap: ()=>push(CategoryDetails(title:category.title ,)),
              child: Center(
                child: Container(
                  width: 102,
                  height: 45,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        child: Image.asset(category.image),
                      ),
                      SizedBox(width: 5),
                      Text(
                        "${category.title}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Theme.of(context).primaryColor),
                      )
                    ],
                  ),
                ),
              ),
            );
          }).toList()),
    );
  }
}

class Cats {
  String title;
  String image;
  Cats({this.image, this.title});
}
