import 'package:beauty_salon/src/MainWidgets/customScaffold.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:beauty_salon/src/provider/genral/aboutProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Terms extends StatefulWidget {
  @override
  _TermsState createState() => _TermsState();
}

class _TermsState extends State<Terms> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: defaultSimpleAppBar(title: "الشروط و الاحكام", context: context),
      service: Provider.of<AboutProvider>(context, listen: false).terms(),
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
