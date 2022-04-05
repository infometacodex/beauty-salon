import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class MyReservationCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 5, bottom: 5),
        child: InkWell(
          onTap: () {
            _AlertOfReservationDetails(context);
          },
          child: Container(
              width: 327,
              // height: 108,
              decoration: BoxDecoration(
                color: const Color(0xffffffff),
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x14000000),
                      offset: Offset(0, 3),
                      blurRadius: 6,
                      spreadRadius: 0)
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(children: [
                  Row(
                    children: const [
                      Text("Reservation number : ",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff707070),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          )),
                      Text("132",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff46095c),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          ))
                    ],
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Row(
                    children: const [
                      Text("Reservation status : ",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff707070),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          )),
                      Text("acceptable",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Colors.green, //Color(0xff46095c)
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          ))
                    ],
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Row(
                    children: const [
                      Text("Shop Name : ",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff707070),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          )),
                      Text("salun alsaeada",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff46095c),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          )),
                    ],
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Row(
                    children: const [
                      Text("booking date : ",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff707070),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          )),
                      Text("2020/12/10",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff46095c),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          )),
                    ],
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Row(
                    children: const [
                      Text("booking Time : ",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff707070),
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          )),
                      Text("‏10:00 AM",
                          style: TextStyle(
                            fontFamily: 'DINNextLTW232',
                            color: Color(0xff3a3a3a),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.normal,
                            letterSpacing: 0.36,
                          ))
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      InkWell(
                        onTap: (){

                        },
                        child: Container(
                            width: 132,
                            height: 32,
                            decoration:  BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                gradient:const LinearGradient(
                                  colors: [
                                    Color(0xffd6246a),
                                    Color(0xff46095c) ],
                                  stops: [0, 1],
                                  begin: Alignment(-0.99, -0.16),
                                  end: Alignment(0.99, 0.16),
                                )
                            ),
                          child:const Center(
                            child: Text("إلغاء الحجز",
                                style: TextStyle(
                                  fontFamily: 'DINNextLTW232',
                                  color: Color(0xffffffff),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FontStyle.normal,
                                )
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                ]),
              )),
        ));
  }

  _AlertOfReservationDetails(context) {
    Alert(
      context: context,
      closeIcon: Padding(
        padding: const EdgeInsets.only(left: 15, top: 0, right: 15),
        child: Container(
          width: 35,
          height: 35,
          decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xffd6246a), Color(0xff46095c)],
                stops: [0, 1],
                begin: Alignment(-0.77, -0.64),
                end: Alignment(0.77, 0.64),
              )),
          child: const Center(
              child: Icon(
            Icons.clear_rounded,
            color: Colors.white,
          )),
        ),
      ),
      title: "تفاصيل الحجز",
      content: Column(
        children: <Widget>[
          const SizedBox(
            height: 10,
          ),
          Row(
            children: const [
              Text("Reservation status : ",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff707070),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Text("acceptable",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Colors.green, //Color(0xff46095c)
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  ))
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          Row(
            children: const [
              Text("Reservation number : ",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff707070),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Text("132",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff46095c),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Spacer()
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          Row(
            children: const [
              Text("Shop Name : ",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff707070),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Text("salun alsaeada",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff3a3a3a),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          Row(
            children: const [
              Text("booking date : ",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff707070),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Text("2020/12/10",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff3a3a3a),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          Row(
            children: const [
              Text("booking Time : ",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff707070),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Text("‏10:00 AM",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff3a3a3a),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  ))
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          Row(
            children: const [
              Text("Number of people : ",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff707070),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Text("2",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff3a3a3a),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  ))
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          Row(
            children: const [
              Text("Required service : ",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff707070),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  )),
              Text("Hair cut",
                  style: TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff3a3a3a),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.36,
                  ))
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          const SizedBox(
            height: 11,
          ),
           InkWell(
             onTap: (){print("lkjhgfd");},
             child: Container(
                width: 280,
                height: 38,
                decoration:  BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient:const LinearGradient(
                      colors: [
                        Color(0xffd6246a),
                        Color(0xff46095c) ],
                      stops: [0, 1],
                      begin: Alignment(-1.00, -0.07),
                      end: Alignment(1.00, 0.07),
                    ),
                ),
               child:const Center(
                 child:  Text("إلغاء الحجز",
                     style: TextStyle(
                       fontFamily: 'DINNextLTW232',
                       color: Color(0xffffffff),
                       fontSize: 15,
                       fontWeight: FontWeight.w500,
                       fontStyle: FontStyle.normal,


                     )
                 ),
               ),
          ),
           )
        ],
      ),
    ).show();
  }
}
