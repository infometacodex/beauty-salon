import 'package:beauty_salon/src/MainWidgets/customScaffold.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:beauty_salon/src/provider/genral/aboutProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AboutUs extends StatefulWidget {
  @override
  _AboutUsState createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: defaultSimpleAppBar(title: "من نحن", context: context),
      service: Provider.of<AboutProvider>(context, listen: false).aboutApp(),
      body: Consumer<AboutProvider>(builder: (context, about, child) {
        return Center(
          child: Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.all(15.0),
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(border: Border.all(color: Colors.black)),
            child: SingleChildScrollView(
              // child: Html(
              //   data: '${about.aboutModle.data[0].details}',
              //   // defaultTextStyle:
              //   //     TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              //   // customTextAlign: (c) => TextAlign.right,
              // ),
            ),
          ),
        );
      }),
    );
  }
}
