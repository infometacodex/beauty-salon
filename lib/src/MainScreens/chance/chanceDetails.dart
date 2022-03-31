// import 'package:beauty_salon/src/MainScreens/home/widget/gallery.dart';
// import 'package:beauty_salon/src/MainScreens/home/widget/homeCategories.dart';
// import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
// import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
// import 'package:beauty_salon/src/MainWidgets/route.dart';
// import 'package:flutter/material.dart';
//
//
// class ChanceDetails extends StatefulWidget {
//   @override
//   _ChanceDetailsState createState() => _ChanceDetailsState();
// }
//
// class _ChanceDetailsState extends State<ChanceDetails> {
//   PageController _controller = new PageController();
//   List<String> images = [
//     "https://image.shutterstock.com/image-illustration/3d-illustration-newly-built-luxury-260nw-1932966368.jpg",
//     "https://i.pinimg.com/originals/c9/aa/f8/c9aaf8853557c381c80ee827db0dad64.jpg",
//     "https://planner5d.com/s/6/images/promo/home/header_image.jpg"
//   ];
//   List<Cats> cats = [
//     Cats(image: "assets/icon/ex/bed.png", title: "3 غرف نوم"),
//     Cats(image: "assets/icon/ex/bathtub.png", title: "2 حمام"),
//     Cats(image: "assets/icon/ex/kitchen.png", title: "1 مطبخ"),
//     Cats(image: "assets/icon/ex/flor.png", title: "4 الطابق "),
//     Cats(image: "assets/icon/ex/enlarge.png", title: "250م")
//   ];
//   List<Cats> cats2 = [
//     Cats(image: "assets/icon/ex/home.png", title: "سوبر لوكس"),
//     Cats(image: "assets/icon/ex/appartments.png", title: "مكيف"),
//     Cats(image: "assets/icon/ex/shop.png", title: "غاز طبيعي "),
//     Cats(image: "assets/icon/ex/villa.png", title: "كابل تليفون"),
//     Cats(image: "assets/icon/ex/region.png", title: "انترنت")
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Stack(children: [
//           Container(
//             height: MediaQuery.of(context).size.height / 2,
//             child: PageView(
//               controller: _controller,
//               children: List.generate(3, (int index) {
//                 return InkWell(
//                     onTap: () => push(Gallery(images: images, index: index)),
//                     child: CustomImageNetwork(image: images[index]));
//               }),
//             ),
//           ),
//           Column(
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Expanded(
//                       flex: 1,
//                       child: InkWell(
//                         onTap: () {
//                           if (_controller.hasClients) {
//                             if (_controller.page.round() == 0) {
//                             } else {
//                               _controller.previousPage(
//                                 duration: Duration(milliseconds: 100),
//                                 curve: Curves.decelerate,
//                               );
//                             }
//                           }
//                         },
//                         child: Icon(Icons.arrow_back_ios, color: Colors.white),
//                       )),
//                   Expanded(
//                     flex: 2,
//                     child: Container(
//                       height: 50,
//                       child: Center(
//                         child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: 3,
//                             itemBuilder: (c, index) => Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: InkWell(
//                                     onTap: () {
//                                       _controller.animateToPage(index,
//                                           duration: Duration(milliseconds: 100),
//                                           curve: Curves.decelerate);
//                                     },
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                           borderRadius:
//                                               BorderRadius.circular(5),
//                                           border: Border.all(
//                                               color: Colors.white, width: 2)),
//                                       height: 50,
//                                       width: 50,
//                                       child: ClipRRect(
//                                         borderRadius: BorderRadius.circular(5),
//                                         child: CustomImageNetwork(
//                                           image: images[index],
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 )),
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                       flex: 1,
//                       child: InkWell(
//                         onTap: () {
//                           if (_controller.hasClients) {
//                             if (_controller.page.round() == 2) {
//                             } else {
//                               _controller.nextPage(
//                                   duration: Duration(milliseconds: 100),
//                                   curve: Curves.decelerate);
//                             }
//                           }
//                         },
//                         child: Icon(
//                           Icons.arrow_forward_ios,
//                           color: Colors.white,
//                         ),
//                       )),
//                 ],
//               ),
//               Container(
//                 height: MediaQuery.of(context).size.height / 1.5,
//                 decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(40),
//                         topRight: Radius.circular(40))),
//                 child: SingleChildScrollView(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           textDirection: TextDirection.rtl,
//                           children: [
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text(
//                                   "شقة للبيع بالمعادى",
//                                   textAlign: TextAlign.end,
//                                   style: TextStyle(
//                                       fontSize: 19,
//                                       color: Theme.of(context).accentColor),
//                                 ),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     Text(
//                                       "المعادى",
//                                       textAlign: TextAlign.end,
//                                       style: TextStyle(
//                                           fontSize: 15,
//                                           color: Theme.of(context).accentColor),
//                                     ),
//                                     Icon(
//                                       Icons.location_on,
//                                       color: Theme.of(context).primaryColor,
//                                       size: 20,
//                                     )
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "780.000 L.E",
//                                   style: TextStyle(
//                                       fontSize: 23,
//                                       color: Colors.red,
//                                       fontWeight: FontWeight.bold),
//                                 ),
//                                 Text(
//                                   "1000.000 L.E",
//                                   style: TextStyle(
//                                       decoration: TextDecoration.lineThrough,
//                                       fontSize: 17,
//                                       color: Colors.grey,
//                                       fontWeight: FontWeight.bold),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(
//                             right: 20.0, left: 20, bottom: 20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           textDirection: TextDirection.rtl,
//                           children: [
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text(
//                                   "عدد المشتركين 15",
//                                   textAlign: TextAlign.end,
//                                   style: TextStyle(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.bold,
//                                       color: Theme.of(context).primaryColor),
//                                 ),
//                                 Icon(Icons.person,
//                                     color: Theme.of(context).primaryColor,
//                                     size: 20)
//                               ],
//                             ),
//                             Text(
//                               "منذ 5 ايام",
//                               style: TextStyle(
//                                   fontSize: 11,
//                                   color: Theme.of(context).accentColor),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Directionality(
//                         textDirection: TextDirection.rtl,
//                         child: GridView.count(
//                             crossAxisCount: 3,
//                             childAspectRatio: 3.5,
//                             mainAxisSpacing: 1.0,
//                             crossAxisSpacing: 0.0,
//                             shrinkWrap: true,
//                             primary: false,
//                             physics: NeverScrollableScrollPhysics(),
//                             children: cats.map((Cats category) {
//                               return InkWell(
//                                 child: Center(
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment: CrossAxisAlignment.end,
//                                     children: [
//                                       Container(
//                                         height: 30,
//                                         width: 30,
//                                         child: Image.asset(category.image),
//                                       ),
//                                       SizedBox(width: 5),
//                                       Text(
//                                         "${category.title}",
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14,
//                                             color:
//                                                 Theme.of(context).primaryColor),
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             }).toList()),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: Text(
//                           "الوصف",
//                           textAlign: TextAlign.end,
//                           style: TextStyle(
//                               fontSize: 18,
//                               color: Theme.of(context).accentColor,
//                               fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(right: 20.0),
//                         child: Text(
//                           "لوريم ايبسوم دولار سيت أميت ,كونسيكتيتور أدايبا يسكينج أليايت,سيت دو أيوسمود تيمبور نا أليكيوا . يوت انيم أد مينيم فينايم,كيواس نوستريد",
//                           textAlign: TextAlign.end,
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Theme.of(context).accentColor,
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       Directionality(
//                         textDirection: TextDirection.rtl,
//                         child: GridView.count(
//                             crossAxisCount: 3,
//                             childAspectRatio: 3.5,
//                             mainAxisSpacing: 1.0,
//                             crossAxisSpacing: 0.0,
//                             shrinkWrap: true,
//                             primary: false,
//                             physics: NeverScrollableScrollPhysics(),
//                             children: cats2.map((Cats category) {
//                               return InkWell(
//                                 child: Center(
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment: CrossAxisAlignment.end,
//                                     children: [
//                                       CircleAvatar(
//                                         radius: 10,
//                                         backgroundColor: Colors.green,
//                                         child: Icon(Icons.check,
//                                             color: Colors.white, size: 12),
//                                       ),
//                                       SizedBox(width: 5),
//                                       Text(
//                                         "${category.title}",
//                                         style: TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14,
//                                             color:
//                                                 Theme.of(context).primaryColor),
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             }).toList()),
//                       ),
//                       SizedBox(height: 20),
//                       CustomBtn(
//                         text: "اشتراك",
//                         onTap: () {},
//                         color: Theme.of(context).primaryColor,
//                         txtColor: Colors.white,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           Positioned(
//               right: 10,
//               top: 10,
//               child: Container(
//                 decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(10)),
//                 height: 30,
//                 width: 30,
//                 child: Center(
//                   child: Icon(Icons.notifaction,
//                       color: Theme.of(context).primaryColor),
//                 ),
//               )),
//           Positioned(
//               left: 10,
//               top: 10,
//               child: InkWell(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(10)),
//                   height: 30,
//                   width: 30,
//                   child: Icon(
//                     Icons.arrow_back,
//                     color: Theme.of(context).primaryColor,
//                     size: 20,
//                   ),
//                 ),
//               )),
//           Positioned(
//               top: 10,
//               left: 10,
//               right: 10,
//               child: Center(
//                 child: SlideCountdownClock(
//                   duration: Duration(minutes: 10),
//                   slideDirection: SlideDirection.Down,
//                   tightLabel: true,
//                   onDone: () {},
//                   separator: "",
//                   decoration: BoxDecoration(color: Colors.white),
//                   textStyle: TextStyle(
//                     fontSize: 18,
//                     color: Theme.of(context).accentColor,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               )),
//         ]),
//       ),
//     );
//   }
// }
