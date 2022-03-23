import 'package:beauty_salon/src/MainScreens/profile/widget/myProductCard.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:flutter/material.dart';


class MyProducts extends StatefulWidget {
  @override
  _MyProductsState createState() => _MyProductsState();
}

class _MyProductsState extends State<MyProducts> {
  bool select = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color.fromRGBO(229, 240, 245, 1),
      appBar: defaultSimpleAppBar(title: "عقاراتي", context: context),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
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
            SizedBox(height: 10),
            Expanded(
                child: ListView.builder(
                    itemCount: select ? 5 : 3,
                    itemBuilder: (c, index) => Padding(
                      padding: const EdgeInsets.only(top:8.0),
                      child: MyProductCard(),
                    )))
          ],
        ),
      ),
    );
  }
}
