
import 'package:beauty_salon/src/MainWidgets/route.dart';
import 'package:beauty_salon/src/provider/Home/HomeProvider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AltasnifHasabDialog extends StatefulWidget {
  @override
  _AltasnifHasabDialogState createState() => new _AltasnifHasabDialogState();
}

class _AltasnifHasabDialogState extends State<AltasnifHasabDialog> {
  bool _accept = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        height: 350,
        child: Column(
          children: <Widget>[
            Row(
              children: [
                InkWell(
                  onTap: () {
                    pop();
                  },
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
                const SizedBox(width: 45,),
                 Text(tr("Category by"),
                    style:const TextStyle(
                      fontFamily: 'DINNextLTW232',
                      color: Color(0xff202020),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.normal,
                      letterSpacing: 0.528,

                    )
                )
              ],
            ),

            const SizedBox(
              height: 10,
            ),
            Container(
              height: 200,
              child: Provider.of<HomeProvider>(context, listen: false).ServiceList == 0 ? Center(child:
              Text(tr("لا يوجد بيانات لعرضها"),
                  style:const TextStyle(
                    fontFamily: 'DINNextLTW232',
                    color: Color(0xff46095c),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    letterSpacing: 0.432,
                  )),):
              Container(
                height: 100,
                child: ListView.builder(
                    addAutomaticKeepAlives: true,
                    itemCount:  Provider.of<HomeProvider>(context, listen: false).ServiceList.length,
                    itemBuilder: (c, index) => Padding(
                        padding:
                        const EdgeInsets.only(right: 15.0, left: 15, top: 10),
                        child: Text("fff"))),
              ),
            )

            // Theme(
            //   data: ThemeData(
            //       unselectedWidgetColor: Color(0xff46095C)),
            //   child: CheckboxListTile(
            //       value: _accept,
            //       onChanged: (value) {
            //         setState(() {
            //           _accept = !_accept;
            //         });
            //       },
            //       activeColor:const Color(0xff46095C),
            //       checkColor: Colors.white,
            //       dense: true,
            //       title: const Text("قص شعر",
            //           style: TextStyle(
            //             fontFamily: 'DINNextLTW232',
            //             color: Color(0xff3a3a3a),
            //             fontSize: 15,
            //             fontWeight: FontWeight.w400,
            //             fontStyle: FontStyle.normal,
            //           )
            //       )
            //   ),
            // ),
            // Theme(
            //   data: ThemeData(
            //       unselectedWidgetColor: Color(0xff46095C)),
            //   child: CheckboxListTile(
            //       value: _accept,
            //       onChanged: (value) {
            //         setState(() {
            //           _accept = !_accept;
            //         });
            //       },
            //       activeColor:const Color(0xff46095C),
            //       checkColor: Colors.white,
            //       dense: true,
            //       title: const Text("قص ذقن",
            //           style: TextStyle(
            //             fontFamily: 'DINNextLTW232',
            //             color: Color(0xff3a3a3a),
            //             fontSize: 15,
            //             fontWeight: FontWeight.w400,
            //             fontStyle: FontStyle.normal,
            //           )
            //       )
            //   ),
            // ),
            // Theme(
            //   data: ThemeData(
            //       unselectedWidgetColor: Color(0xff46095C)),
            //   child: CheckboxListTile(
            //       value: _accept,
            //       onChanged: (value) {
            //         setState(() {
            //           _accept = !_accept;
            //         });
            //       },
            //       activeColor:const Color(0xff46095C),
            //       checkColor: Colors.white,
            //       dense: true,
            //       title: const Text("بادكير",
            //           style: TextStyle(
            //             fontFamily: 'DINNextLTW232',
            //             color: Color(0xff3a3a3a),
            //             fontSize: 15,
            //             fontWeight: FontWeight.w400,
            //             fontStyle: FontStyle.normal,
            //           )
            //       )
            //   ),
            // ),
            // Theme(
            //   data: ThemeData(
            //       unselectedWidgetColor: Color(0xff46095C)),
            //   child: CheckboxListTile(
            //       value: _accept,
            //       onChanged: (value) {
            //         setState(() {
            //           _accept = !_accept;
            //         });
            //       },
            //       activeColor:const Color(0xff46095C),
            //       checkColor: Colors.white,
            //       dense: true,
            //       title: const Text("استشوار",
            //           style: TextStyle(
            //             fontFamily: 'DINNextLTW232',
            //             color: Color(0xff3a3a3a),
            //             fontSize: 15,
            //             fontWeight: FontWeight.w400,
            //             fontStyle: FontStyle.normal,
            //           )
            //       )
            //   ),
            // ),
            // Theme(
            //   data: ThemeData(
            //       unselectedWidgetColor: Color(0xff46095C)),
            //   child: CheckboxListTile(
            //       value: _accept,
            //       onChanged: (value) {
            //         setState(() {
            //           _accept = !_accept;
            //         });
            //       },
            //       activeColor:const Color(0xff46095C),
            //       checkColor: Colors.white,
            //       dense: true,
            //       title: const Text("صبغة شعر",
            //           style: TextStyle(
            //             fontFamily: 'DINNextLTW232',
            //             color: Color(0xff3a3a3a),
            //             fontSize: 15,
            //             fontWeight: FontWeight.w400,
            //             fontStyle: FontStyle.normal,
            //           )
            //       )
            //   ),
            // ),
            // Theme(
            //   data: ThemeData(
            //       unselectedWidgetColor: Color(0xff46095C)),
            //   child: CheckboxListTile(
            //       value: _accept,
            //       onChanged: (value) {
            //         setState(() {
            //           _accept = !_accept;
            //         });
            //       },
            //       activeColor:const Color(0xff46095C),
            //       checkColor: Colors.white,
            //       dense: true,
            //       title: const Text("فرد شعر",
            //           style: TextStyle(
            //             fontFamily: 'DINNextLTW232',
            //             color: Color(0xff3a3a3a),
            //             fontSize: 15,
            //             fontWeight: FontWeight.w400,
            //             fontStyle: FontStyle.normal,
            //           )
            //       )
            //   ),
            // ),

          ],
        ),
      ),
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: InkWell(
            onTap: () {
              pop();
            },
            child: Container(
              width: 280,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Color(0xffd6246a), Color(0xff46095c)],
                  stops: [0, 1],
                  begin: Alignment(-1.00, -0.07),
                  end: Alignment(1.00, 0.07),
                ),
              ),
              child: const Center(
                child: Text("Category",
                    style: TextStyle(
                      fontFamily: 'DINNextLTW232',
                      color: Color(0xffffffff),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      fontStyle: FontStyle.normal,
                    )),
              ),
            ),
          ),
        )
      ],

    );
  }
}
