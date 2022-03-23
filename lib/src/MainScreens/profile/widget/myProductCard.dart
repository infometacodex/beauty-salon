import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MyProductCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10), color: Colors.white),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          Container(
            height: 120,
            child: Padding(
              padding: const EdgeInsets.only(right:5.0,left: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(FontAwesomeIcons.edit,size: 17,color: Theme.of(context).primaryColor,),
                  Icon(Icons.delete,color: Colors.red,),
                ],
              ),
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              height: 120,
              width: 120,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(10)),
              child: CustomImageNetwork(
                  image:
                      "https://image.shutterstock.com/image-illustration/3d-illustration-newly-built-luxury-260nw-1932966368.jpg"),
            ),
          ),
          SizedBox(width: 10),
          Container(
            height: 120,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "شقة للبيع",
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor),
                ),
                Text(
                  "المساحة 250 م",
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontSize: 15,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "المعادى",
                      textAlign: TextAlign.end,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor),
                    ),
                    Icon(
                      Icons.location_on,
                      color: Theme.of(context).primaryColor,
                      size: 15,
                    )
                  ],
                ),
                Text(
                  "780.000 L.E",
                  textAlign: TextAlign.end,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).accentColor),
                ),
              ],
            ),
          ),
          Expanded(
              child: Container(
                  height: 120,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 15),
                    child: Text(
                      "منذ 5 ايام",
                      style: TextStyle(fontSize: 11),
                    ),
                  )))
        ],
      ),
    );
  }
}
