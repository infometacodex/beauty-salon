import 'package:beauty_salon/src/MainScreens/home/widget/search.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'filterBtn.dart';

class HomeSearchWidget extends StatefulWidget {
  @override
  _HomeSearchWidgetState createState() => _HomeSearchWidgetState();
}

class _HomeSearchWidgetState extends State<HomeSearchWidget> {
  int select = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FilterBtn(
            icon: "assets/icon/filter.svg",
            ontap: () => SearchBottomSheet().show(context: context)),
        SizedBox(width: 10),
        FilterBtn(
            icon: "assets/icon/sort.svg",
            ontap: () => showModalBottomSheet(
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
                            "ترتيب حسب",
                            style: TextStyle(
                                fontSize: 20,
                                color: Theme.of(context).accentColor,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        StatefulBuilder(
                          builder: (c, setState) => Expanded(
                            child: ListView.builder(
                              itemCount: filters.length,
                              itemBuilder: (_, index) {
                                return Padding(
                                  padding:
                                      const EdgeInsets.only(right: 8.0, top: 5),
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    child: Row(
                                      textDirection: TextDirection.rtl,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Radio(
                                            value: select,
                                            groupValue: index,
                                            onChanged: (c) {
                                              setState(() {
                                                select = index;
                                              });
                                            }),
                                        Text(
                                          "${filters[index].title}",
                                          textAlign: TextAlign.end,
                                          style: TextStyle(
                                              fontSize: 20,
                                              color: Theme.of(context)
                                                  .accentColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        CustomBtn(
                          text: "ترتيب",
                          onTap: () {
                            Navigator.pop(context);
                          },
                          txtColor: Colors.white,
                        )
                      ],
                    ),
                  );
                })),
        SizedBox(width: 10),
        Expanded(
          child: TextFormField(
            textAlign: TextAlign.right,
            keyboardType: TextInputType.text,
            onChanged: (v) {},
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: SvgPicture.asset("assets/icon/search.svg"),
              ),
              suffixIconConstraints:
                  BoxConstraints(maxWidth: 40, maxHeight: 20),
              border: InputBorder.none,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(229, 240, 245, 1)),
                borderRadius: BorderRadius.circular(10.0),
              ),
              focusedErrorBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(10.0),
              ),
              disabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(10.0),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(10.0),
              ),
              hintText: "ابحث",
              hintStyle: TextStyle(color: Colors.grey),
              contentPadding: EdgeInsets.only(top: 0, right: 10),
            ),
          ),
        ),
      ],
    );
  }

  final List<Filter> filters = [
    Filter(id: 0, title: "الأكثر مشاهدة"),
    Filter(id: 1, title: "الاحدث"),
    Filter(id: 2, title: "السعر من الأقل الى الاعلى"),
    Filter(id: 3, title: "السعر من الاعلى الى الاقل"),
    Filter(id: 4, title: "المساحة من الأقل الى الاعلى"),
    Filter(id: 5, title: "المساحة من الاعلى الى الاقل"),
  ];
}

class Filter {
  int id;
  String title;
  Filter({this.id, this.title});
}
