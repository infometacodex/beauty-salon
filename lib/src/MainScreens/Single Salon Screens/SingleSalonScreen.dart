import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:flutter/material.dart';
import 'package:smooth_star_rating/smooth_star_rating.dart';

class SingleSalonScreen extends StatefulWidget {
  const SingleSalonScreen({Key key}) : super(key: key);

  @override
  _SingleSalonScreenState createState() => _SingleSalonScreenState();
}

class _SingleSalonScreenState extends State<SingleSalonScreen> {
  var rating = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(105.0),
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
                        "نسيت كلمة المرور",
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
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, bottom: 25),
                      child: SizedBox(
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
        body: ListView(children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 200,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 160,
                          width: 110,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10)),
                          child: Image.asset(
                            "assets/images/1.png",
                            fit: BoxFit.fill,
                          ),
                          // CustomImageNetwork(
                          //     image:
                          //         "https://image.shutterstock.com/image-illustration/3d-illustration-newly-built-luxury-260nw-1932966368.jpg"),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 160,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          const Text("يمكنك الآن تقييم الحلاق",
                              style: TextStyle(
                                fontFamily: 'DINNextLTW232',
                                color: Color(0xff3a3a3a),
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                fontStyle: FontStyle.normal,
                                letterSpacing: 0.312,
                              )),
                          SizedBox(
                              width: 200,
                              height: 32,
                              child: Center(
                                child: SmoothStarRating(
                                  rating: rating,
                                  isReadOnly: false,
                                  size: 30,
                                  color: Colors.amber,
                                  borderColor: const Color(0xff202020),
                                  filledIconData: Icons.star,
                                  halfFilledIconData: Icons.star_half,
                                  defaultIconData: Icons.star_border,
                                  starCount: 5,
                                  allowHalfRating: true,
                                  spacing: 2.0,
                                  onRated: (value) {
                                    print("rating value -> $value");
                                    // print("rating value dd -> ${value.truncate()}");
                                  },
                                ),
                              )),
                          Container(
                            width: 180,
                            height: 35,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xffd6246a),
                                    Color(0xff46095c)
                                  ],
                                  stops: [0, 1],
                                  begin: Alignment(-0.99, -0.10),
                                  end: Alignment(0.99, 0.10),
                                  // angle: 96,
                                  // scale: undefined,
                                )),
                            child: const Center(
                              child: Text("مراسلة",
                                  style: TextStyle(
                                    fontFamily: 'DINNextLTW232',
                                    color: Color(0xffffffff),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FontStyle.normal,
                                  )),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              const Divider(
                color: Color(0xffe9e8e8),
                height: 1,
              ),
              const Padding(
                padding: EdgeInsets.only(left: 30, right: 30, top: 20),
                child: Text("عنوان المحل",
                    style: TextStyle(
                      fontFamily: 'DINNextLTW232',
                      color: Color(0xff202020),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      letterSpacing: 0.528,
                    )),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 30, right: 30, top: 20, bottom: 20),
                child: Row(
                  children: [
                    Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(11.0),
                          child: Image.asset(
                            "assets/images/pin-icon.png",
                            fit: BoxFit.fill,
                          ),
                        )),
                    const SizedBox(
                      width: 5,
                    ),
                    const Text("شارع العليا - تبوك",
                        style: TextStyle(
                          fontFamily: 'DINNextLTW23',
                          color: Color(0xff3a3a3a),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          fontStyle: FontStyle.normal,
                          letterSpacing: 0.36,
                        ))
                  ],
                ),
              ),
              const Divider(
                color: Color(0xffe9e8e8),
                height: 1,
              ),
              const Padding(
                padding: EdgeInsets.only(left: 30, right: 30, top: 20),
                child: Text("مواعيد العمل",
                    style: TextStyle(
                      fontFamily: 'DINNextLTW232',
                      color: Color(0xff202020),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      letterSpacing: 0.528,
                    )),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30, top: 20),
                child: Row(
                  children: [
                    Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(11.0),
                          child: const Icon(Icons.access_time),
                        )),
                    const SizedBox(
                      width: 5,
                    ),
                    const Text("السبت إلى الخميس - 9 ص إلى 11:30 م",
                        style: TextStyle(
                          fontFamily: 'DINNextLTW23',
                          color: Color(0xff3a3a3a),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          fontStyle: FontStyle.normal,
                          letterSpacing: 0.36,
                        ))
                  ],
                ),
              ),
              const Divider(
                color: Color(0xffe9e8e8),
                height: 1,
              ),
              const Padding(
                padding:
                    EdgeInsets.only(left: 30, right: 30, top: 20, bottom: 20),
                child: Text("الخدمات",
                    style: TextStyle(
                      fontFamily: 'DINNextLTW232',
                      color: Color(0xff202020),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      letterSpacing: 0.528,
                    )),
              ),
              MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: GridView.builder(
                    shrinkWrap: true,
                    primary: false,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: 6,
                    itemBuilder: (BuildContext context, int index) {
                      return  Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                            width: 104,
                            height: 400,
                            decoration: new BoxDecoration(
                              color: Color(0xffffffff),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [BoxShadow(
                                  color: Color(0x14000000),
                                  offset: Offset(0,3),
                                  blurRadius: 6,
                                  spreadRadius: 0

                              ) ],

                            )
                        ),
                      );
                    }),
              ),


            ],
          ),
        ]));
  }
}
