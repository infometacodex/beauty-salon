import 'package:beauty_salon/common.dart';
import 'package:flutter/material.dart';

class NotifactionScreen extends StatefulWidget {
  @override
  _NotifactionScreenState createState() => _NotifactionScreenState();
}

class _NotifactionScreenState extends State<NotifactionScreen> {
  String title = "هذه المكان مخصص لوضع عنوان الإشعار";
  String content =
      "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، حيث يمكنك أن  مثل هذا النص ";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                        child:  Text("notifactions",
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
              Padding(
                padding: EdgeInsets.only(left: 20,right: 20,bottom: 25),
                child: Positioned.fill(
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: InkWell(
                        onTap: (){Scaffold.of(context).openEndDrawer();},
                        child: Container(
                          width: 40,
                          height: 40,
                          child: Image.asset(
                            "assets/images/Group 717.png",
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),

                    )),
              ),
            ],
          )
      ),
      body: SafeArea(
          child:Stack(
              children:[
                Padding(
                    padding: const EdgeInsets.only(left: 8,right: 8,top: 8,bottom: 30),
                    child:  ListView.builder(
                        addAutomaticKeepAlives: true,
                        itemCount: 10,
                        itemBuilder: (c, index) => Padding(
                            padding: const EdgeInsets.only(right: 15.0, left: 15, top: 10),
                            child:  Container(
                              // width: 151,
                              // height: 207,
                              decoration:  BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const[BoxShadow(
                                  color: Color(0x0c060dd9),
                                  offset: Offset(0,5),
                                  blurRadius: 8,) ],),
                              child:  Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "${DateTime.now().day} / ${DateTime.now().month}/ ${DateTime.now().year}",
                                              style: TextStyle(color: Colors.grey),
                                            ),
                                          ]),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                            width: MediaQuery.of(context).size.width - 60,
                                            child: Text(
                                              content,
                                              textAlign: TextAlign.end,style: TextStyle(
                                              fontFamily: 'DINNextLTW232',
                                              color: Color(0xff3a3a3a),
                                              fontSize: 15,
                                              fontWeight: FontWeight.w400,
                                              fontStyle: FontStyle.normal,
                                              letterSpacing: 0.36,

                                            )
                                            )),
                                      ),
                                      // Divider()
                                    ]),
                              ),
                            )
                        ))
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child:Container(
                    height: 30,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage("assets/images/white.png"),fit: BoxFit.fill)
                    ),
                  ),
                ),//want to fixed widget when keyboard will appear

              ]
          )
      )
    );
  }
}
