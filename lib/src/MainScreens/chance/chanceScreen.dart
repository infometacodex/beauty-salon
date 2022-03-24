import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:flutter/material.dart';

import 'chanceDetails.dart';

class ChanceScreen extends StatefulWidget {
  @override
  _ChanceScreenState createState() => _ChanceScreenState();
}

class _ChanceScreenState extends State<ChanceScreen> {
  bool select = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("",
              style: TextStyle(
                  color: Theme.of(context).accentColor,
                  fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor: Colors.white,
          leading: null,
        ),
        backgroundColor: Color.fromRGBO(229, 240, 245, 1),
        // body: Padding(
        //   padding: const EdgeInsets.all(8.0),
        //   child: Column(
        //     children: [
        //       Row(
        //         mainAxisAlignment: MainAxisAlignment.spaceAround,
        //         textDirection: TextDirection.rtl,
        //         children: [
        //           InkWell(
        //             onTap: () => setState(() => select = !select),
        //             child: Container(
        //               width: MediaQuery.of(context).size.width / 3,
        //               decoration: BoxDecoration(
        //                   borderRadius: BorderRadius.circular(10),
        //                   color: !select
        //                       ? Theme.of(context).primaryColor
        //                       : Colors.white),
        //               child: Center(
        //                 child: Padding(
        //                   padding: const EdgeInsets.all(10.0),
        //                   child: Text(
        //                     "للبيع",
        //                     style: TextStyle(
        //                         color: !select ? Colors.white : Colors.black,
        //                         fontSize: 15,
        //                         fontWeight: FontWeight.bold),
        //                   ),
        //                 ),
        //               ),
        //             ),
        //           ),
        //           InkWell(
        //             onTap: () => setState(() => select = !select),
        //             child: Container(
        //               width: MediaQuery.of(context).size.width / 3,
        //               decoration: BoxDecoration(
        //                   borderRadius: BorderRadius.circular(10),
        //                   color: select
        //                       ? Theme.of(context).primaryColor
        //                       : Colors.white),
        //               child: Center(
        //                 child: Padding(
        //                   padding: const EdgeInsets.all(10.0),
        //                   child: Text(
        //                     "للايجار",
        //                     style: TextStyle(
        //                         color: select ? Colors.white : Colors.black,
        //                         fontSize: 15,
        //                         fontWeight: FontWeight.bold),
        //                   ),
        //                 ),
        //               ),
        //             ),
        //           ),
        //         ],
        //       ),
        //       Expanded(
        //         child: ListView.builder(
        //             shrinkWrap: true,
        //             itemCount: select ? 2 : 5,
        //             itemBuilder: (c, index) => Padding(
        //                   padding: const EdgeInsets.only(top: 8.0),
        //                   child: InkWell(
        //                     // onTap: () => push(ChanceDetails()),
        //                     child: Container(
        //                       width: MediaQuery.of(context).size.width,
        //                       decoration: BoxDecoration(
        //                           borderRadius: BorderRadius.circular(10),
        //                           color: Colors.white),
        //                       child: Column(
        //                         children: [
        //                           ClipRRect(
        //                             borderRadius: BorderRadius.circular(10),
        //                             child: Container(
        //                               height: 120,
        //                               width: MediaQuery.of(context).size.width,
        //                               decoration: BoxDecoration(
        //                                   borderRadius:
        //                                       BorderRadius.circular(10)),
        //                               child: CustomImageNetwork(
        //                                   image:
        //                                       "https://image.shutterstock.com/image-illustration/3d-illustration-newly-built-luxury-260nw-1932966368.jpg"),
        //                             ),
        //                           ),
        //                           Padding(
        //                             padding: const EdgeInsets.only(
        //                                 top: 8.0,
        //                                 bottom: 8,
        //                                 right: 20,
        //                                 left: 20),
        //                             child: Row(
        //                               mainAxisAlignment:
        //                                   MainAxisAlignment.spaceBetween,
        //                               textDirection: TextDirection.rtl,
        //                               crossAxisAlignment:
        //                                   CrossAxisAlignment.start,
        //                               children: [
        //                                 Column(
        //                                   crossAxisAlignment:
        //                                       CrossAxisAlignment.end,
        //                                   mainAxisAlignment:
        //                                       MainAxisAlignment.start,
        //                                   children: [
        //                                     Text(
        //                                       "شقة بالمعادى",
        //                                       textAlign: TextAlign.end,
        //                                       style: TextStyle(
        //                                           fontSize: 18,
        //                                           fontWeight: FontWeight.bold,
        //                                           color: Theme.of(context)
        //                                               .primaryColor),
        //                                     ),
        //                                     Text(
        //                                       "المساحة 250 م",
        //                                       textAlign: TextAlign.end,
        //                                       style: TextStyle(
        //                                         fontSize: 15,
        //                                       ),
        //                                     ),
        //                                     Row(
        //                                       mainAxisAlignment:
        //                                           MainAxisAlignment.start,
        //                                       crossAxisAlignment:
        //                                           CrossAxisAlignment.start,
        //                                       children: [
        //                                         Text(
        //                                           "المعادى",
        //                                           textAlign: TextAlign.end,
        //                                           style: TextStyle(
        //                                               fontSize: 14,
        //                                               fontWeight:
        //                                                   FontWeight.bold,
        //                                               color: Theme.of(context)
        //                                                   .primaryColor),
        //                                         ),
        //                                         Icon(
        //                                           Icons.location_on,
        //                                           color: Theme.of(context)
        //                                               .primaryColor,
        //                                           size: 15,
        //                                         )
        //                                       ],
        //                                     ),
        //                                   ],
        //                                 ),
        //                                 Column(
        //                                   children: [
        //                                     Text(
        //                                       "780.000 L.E",
        //                                       textAlign: TextAlign.end,
        //                                       style: TextStyle(
        //                                           fontSize: 18,
        //                                           fontWeight: FontWeight.bold,
        //                                           color: Colors.red),
        //                                     ),
        //                                     Text(
        //                                       "780.000 L.E",
        //                                       textAlign: TextAlign.end,
        //                                       style: TextStyle(
        //                                           decoration: TextDecoration
        //                                               .lineThrough,
        //                                           fontSize: 14,
        //                                           color: Colors.grey),
        //                                     ),
        //                                   ],
        //                                 ),
        //                               ],
        //                             ),
        //                           )
        //                         ],
        //                       ),
        //                     ),
        //                   ),
        //                 )),
        //       ),
        //     ],
        //   ),
        // ),
      ),
    );
  }
}
