import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:flutter/material.dart';


class MyOrdersScreens extends StatefulWidget {
  const MyOrdersScreens({Key key}) : super(key: key);

  @override
  _MyOrdersScreensState createState() => _MyOrdersScreensState();
}

class _MyOrdersScreensState extends State<MyOrdersScreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize:const Size.fromHeight(105.0),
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
                    padding: EdgeInsets.only(left: 20, right: 20, bottom: 30),
                    child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Text(
                          "الطلبات",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xffffffff),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.528,
                          ),
                          textAlign: TextAlign.center,
                        )),
                  )),
              Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: InkWell(
                      onTap: () {
                        pop();
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25),
                        child:  SizedBox(
                          width: 40,
                          height: 40,
                          child: Image.asset(
                            "assets/images/Group 703.png",
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                  )),
            ],
          )),
      body: Column(
        children: [
          const SizedBox(height: 10,),
           Padding(
             padding: const EdgeInsets.all(20.0),
             child: Container(
                height: 44,
                decoration:  BoxDecoration(
                  border: Border.all(color: Colors.black45),
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(10)
                )
          ),
           ),
          Expanded(
            child: ListView.builder(
                addAutomaticKeepAlives: true,
                itemCount: 10,
                itemBuilder: (c, index) =>
                    Padding(
                        padding: const EdgeInsets.only(
                            right: 20.0, left: 20, top: 10),
                        child: Container(
                          decoration:  BoxDecoration(
                            color: const Color(0xffffffff),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow:const [BoxShadow(
                                color: Color(0x14000000),
                                offset: Offset(0,3),
                                blurRadius: 6,
                                spreadRadius: 0

                            ) ],

                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text("salun alsaeada",
                                      style: TextStyle(
                                        fontFamily: 'DINNextLTW232',
                                        color: Color(0xff46095c),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FontStyle.normal,
                                        letterSpacing: 0.432,

                                      ),
                                    ),
                                    SizedBox(height: 7,),
                                    Text("This text is an example of of a ....",
                                        style: TextStyle(
                                          fontFamily: 'DINNextLTW232',
                                          color: Color(0xff3a3a3a),
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          fontStyle: FontStyle.normal,
                                          letterSpacing: 0.36,

                                        )
                                    ),
                                    SizedBox(height: 7,),
                                    Text("11:14 AM",
                                        style: TextStyle(
                                          fontFamily: 'DINNextLTW232',
                                          color: Color(0xff8a8a8a),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400,
                                          fontStyle: FontStyle.normal,
                                          letterSpacing: 0.312,

                                        )
                                    )
                                  ],
                                ),
                                Container(
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      border: Border.all(color: Colors.white,width: 3),
                                      borderRadius: BorderRadius.circular(80)),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(80),

                                    child: CustomImageNetwork(
                                        image:
                                        "https://upload.wikimedia.org/wikipedia/commons/a/a0/Andrzej_Person_Kancelaria_Senatu.jpg"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                    )),
          ),
          const SizedBox(height: 20,),

        ],
      ),
    );
  }
}
