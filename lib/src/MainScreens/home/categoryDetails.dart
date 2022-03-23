import 'package:beauty_salon/src/MainScreens/home/widget/homeHoryCard.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:flutter/material.dart';


class CategoryDetails extends StatefulWidget {
  final String title;

  const CategoryDetails({Key key, this.title}) : super(key: key);
  @override
  _CategoryDetailsState createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  bool select = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(229, 240, 245, 1),
      appBar: defaultSimpleAppBar(context: context, title: "${widget.title}"),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                textDirection: TextDirection.rtl,
                children: [
                  InkWell(
                    onTap: () => setState(() => select = !select),
                    child: Container(
                      width: MediaQuery.of(context).size.width / 3,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: !select
                              ? Theme.of(context).primaryColor
                              : Colors.white),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            "للبيع",
                            style: TextStyle(
                                color: !select ? Colors.white : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => setState(() => select = !select),
                    child: Container(
                      width: MediaQuery.of(context).size.width / 3,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: select
                              ? Theme.of(context).primaryColor
                              : Colors.white),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            "للايجار",
                            style: TextStyle(
                                color: select ? Colors.white : Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            Expanded(
              child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (c, index) => Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: HomeHoriCard(),
                      )),
            ),
          ],
        ),
      ),
    );
  }
}
