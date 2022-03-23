import 'package:beauty_salon/src/Helpers/Widgets/gallery.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'widget/homeCategories.dart';

class ProductDetails extends StatefulWidget {
  @override
  _ProductDetailsState createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  PageController _controller = new PageController();
  List<String> images = [
    "https://image.shutterstock.com/image-illustration/3d-illustration-newly-built-luxury-260nw-1932966368.jpg",
    "https://i.pinimg.com/originals/c9/aa/f8/c9aaf8853557c381c80ee827db0dad64.jpg",
    "https://planner5d.com/s/6/images/promo/home/header_image.jpg"
  ];
  List<Cats> cats = [
    Cats(image: "assets/icon/ex/bed.png", title: "3 غرف نوم"),
    Cats(image: "assets/icon/ex/bathtub.png", title: "2 حمام"),
    Cats(image: "assets/icon/ex/kitchen.png", title: "1 مطبخ"),
    Cats(image: "assets/icon/ex/flor.png", title: "4 الطابق "),
    Cats(image: "assets/icon/ex/enlarge.png", title: "250م")
  ];
  List<Cats> cats2 = [
    Cats(image: "assets/icon/ex/home.png", title: "سوبر لوكس"),
    Cats(image: "assets/icon/ex/appartments.png", title: "مكيف"),
    Cats(image: "assets/icon/ex/shop.png", title: "غاز طبيعي "),
    Cats(image: "assets/icon/ex/villa.png", title: "كابل تليفون"),
    Cats(image: "assets/icon/ex/region.png", title: "انترنت")
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(children: [
          Container(
            height: MediaQuery.of(context).size.height / 2,
            child: PageView(
              controller: _controller,
              children: List.generate(3, (int index) {
                return InkWell(
                    onTap: () => push(Gallery(images: images, index: index)),
                    child: CustomImageNetwork(image: images[index]));
              }),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          if (_controller.hasClients) {
                            if (_controller.page.round() == 0) {
                            } else {
                              _controller.previousPage(
                                duration: Duration(milliseconds: 100),
                                curve: Curves.decelerate,
                              );
                            }
                          }
                        },
                        child: Icon(Icons.arrow_back_ios, color: Colors.white),
                      )),
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 50,
                      child: Center(
                        child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 3,
                            itemBuilder: (c, index) => Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () {
                                      _controller.animateToPage(index,
                                          duration: Duration(milliseconds: 100),
                                          curve: Curves.decelerate);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          border: Border.all(
                                              color: Colors.white, width: 2)),
                                      height: 50,
                                      width: 50,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(5),
                                        child: CustomImageNetwork(
                                          image: images[index],
                                        ),
                                      ),
                                    ),
                                  ),
                                )),
                      ),
                    ),
                  ),
                  Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          if (_controller.hasClients) {
                            if (_controller.page.round() == 2) {
                            } else {
                              _controller.nextPage(
                                  duration: Duration(milliseconds: 100),
                                  curve: Curves.decelerate);
                            }
                          }
                        },
                        child: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                        ),
                      )),
                ],
              ),
              Container(
                height: MediaQuery.of(context).size.height / 1.5,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40))),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          textDirection: TextDirection.rtl,
                          children: [
                            Text(
                              "شقة للبيع بالمعادى",
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                  fontSize: 19,
                                  color: Theme.of(context).accentColor),
                            ),
                            Text(
                              "780.000 L.E",
                              style: TextStyle(
                                  fontSize: 23,
                                  color: Theme.of(context).accentColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            right: 20.0, left: 20, bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          textDirection: TextDirection.rtl,
                          children: [
                            Text(
                              "المعادى",
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                  fontSize: 15,
                                  color: Theme.of(context).accentColor),
                            ),
                            Text(
                              "منذ 5 ايام",
                              style: TextStyle(
                                  fontSize: 11,
                                  color: Theme.of(context).accentColor),
                            ),
                          ],
                        ),
                      ),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: GridView.count(
                            crossAxisCount: 3,
                            childAspectRatio: 3.5,
                            mainAxisSpacing: 1.0,
                            crossAxisSpacing: 0.0,
                            shrinkWrap: true,
                            primary: false,
                            physics: NeverScrollableScrollPhysics(),
                            children: cats.map((Cats category) {
                              return InkWell(
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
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
                                            color:
                                                Theme.of(context).primaryColor),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }).toList()),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Text(
                          "الوصف",
                          textAlign: TextAlign.end,
                          style: TextStyle(
                              fontSize: 18,
                              color: Theme.of(context).accentColor,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: Text(
                          "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور نا أليكيوا . يوت انيم أد مينيم فينايم,كيواس نوستريد",
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).accentColor,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: GridView.count(
                            crossAxisCount: 3,
                            childAspectRatio: 3.5,
                            mainAxisSpacing: 1.0,
                            crossAxisSpacing: 0.0,
                            shrinkWrap: true,
                            primary: false,
                            physics: NeverScrollableScrollPhysics(),
                            children: cats2.map((Cats category) {
                              return InkWell(
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      CircleAvatar(
                                        radius: 10,
                                        backgroundColor: Colors.green,
                                        child: Icon(Icons.check,
                                            color: Colors.white, size: 12),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "${category.title}",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            color:
                                                Theme.of(context).primaryColor),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }).toList()),
                      ),
                      SizedBox(height: 20),
                      CustomBtn(
                        text: "تواصل",
                        onTap: () => showModalBottomSheet(
                            backgroundColor: Colors.black12,
                            context: context,
                            builder: (_) {
                              return Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: const Radius.circular(50.0),
                                      topRight: const Radius.circular(50.0),
                                    ),
                                    color: Colors.white),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "تواصل مع صاحب الاعلان",
                                        style: TextStyle(
                                            fontSize: 20,
                                            color:
                                                Theme.of(context).accentColor,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    SizedBox(height: 50),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: Container(
                                          height: 70,
                                          width: 70,
                                          decoration: BoxDecoration(
                                              color: Colors.black,
                                              borderRadius:
                                                  BorderRadius.circular(100)),
                                          child: CustomImageNetwork(
                                              image:
                                                  "https://upload.wikimedia.org/wikipedia/commons/a/a0/Andrzej_Person_Kancelaria_Senatu.jpg")),
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      "مروان محمد خالد",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "mero@gmail.com",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "010000001000",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 70),
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              launch(
                                                  "https://wa.me/${010000001000}");
                                            },
                                            child: Icon(
                                                FontAwesomeIcons.whatsapp,
                                                size: 50,
                                                color: Colors.green),
                                          ),
                                          InkWell(
                                            onTap: () async {
                                              await FlutterPhoneDirectCaller.callNumber("010000001000");
                                            },
                                            child: Icon(FontAwesomeIcons.phone,
                                                size: 50,
                                                color: Theme.of(context)
                                                    .primaryColor),
                                          ),
                                        ]),
                                    SizedBox(height: 40),
                                  ],
                                ),
                              );
                            }),
                        color: Theme.of(context).primaryColor,
                        txtColor: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
              right: 10,
              top: 10,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                height: 30,
                width: 30,
                child: Center(
                  child: Icon(Icons.favorite,
                      color: Theme.of(context).primaryColor),
                ),
              )),
          Positioned(
              left: 10,
              top: 10,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  height: 30,
                  width: 30,
                  child: Icon(
                    Icons.arrow_back,
                    color: Theme.of(context).primaryColor,
                    size: 20,
                  ),
                ),
              )),
        ]),
      ),
    );
  }
}
