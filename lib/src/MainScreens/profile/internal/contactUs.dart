import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:beauty_salon/src/provider/genral/aboutProvider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUs extends StatefulWidget {
  @override
  _ContactUsState createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  final _form = GlobalKey<FormState>();
  bool autoError = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: defaultSimpleAppBar(title: "تواصل معنا", context: context),
      body: Consumer<AboutProvider>(builder: (context, contact, child) {
        return Form(
          key: _form,
          autovalidateMode:
              autoError ? AutovalidateMode.always : AutovalidateMode.disabled,
          child: Padding(
            padding: const EdgeInsets.only(right: 40.0, left: 40, top: 28),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, top: 10),
                    child: Text(
                      "الاسم",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  TextFormField(
                    textAlign: TextAlign.right,
                    validator: (value) {
                      if (value.isEmpty) {
                        return "الاسم مطلوب";
                      }
                      return null;
                    },
                    onChanged: (v) => contact.name = v,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[400],
                      border: InputBorder.none,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      disabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedErrorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      contentPadding:
                          EdgeInsets.only(top: 10, right: 10, left: 10),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, top: 10),
                    child: Text(
                      "البريد الالكترونى",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  TextFormField(
                    textAlign: TextAlign.right,
                    validator: (value) {
                      if (value.isEmpty) {
                        return "البريد مطلوب";
                      }
                      return null;
                    },
                    onChanged: (v) => contact.email = v,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[400],
                      border: InputBorder.none,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      disabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedErrorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      contentPadding:
                          EdgeInsets.only(top: 10, right: 10, left: 10),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, top: 10),
                    child: Text(
                      "موبايل",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  TextFormField(
                    textAlign: TextAlign.right,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value.isEmpty) {
                        return "الموبايل مطلوب";
                      }
                      return null;
                    },
                    onChanged: (v) => contact.phone = v,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[400],
                      border: InputBorder.none,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      disabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedErrorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      contentPadding:
                          EdgeInsets.only(top: 10, right: 10, left: 10),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, top: 10),
                    child: Text(
                      "الرسالة",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  TextFormField(
                    textAlign: TextAlign.right,
                    maxLines: 5,
                    validator: (value) {
                      if (value.isEmpty) {
                        return "الرسالة مطلوب";
                      }
                      return null;
                    },
                    onChanged: (v) => contact.msg = v,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[400],
                      border: InputBorder.none,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      errorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      disabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedErrorBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      contentPadding:
                          EdgeInsets.only(top: 10, right: 10, left: 10),
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomBtn(
                    text: "ارسال",
                    onTap: () {
                      setState(() => autoError = true);
                      final isValid = _form.currentState.validate();
                      if (!isValid) {
                        return;
                      }
                      _form.currentState.save();
                      contact.contactUs();
                    },
                    color: Colors.red,
                    txtColor: Colors.white,
                    heigh: 45,
                  ),
                  SizedBox(height: 20),
                  InkWell(
                    onTap: _sendWhatsApp,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "تواصل معنا عبر واتساب",
                              style: TextStyle(color: Colors.red, fontSize: 16),
                            ),
                            SizedBox(height: 2),
                            Text("0106669586",
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold))
                          ],
                        ),
                        SizedBox(width: 10),
                        Icon(
                          FontAwesomeIcons.whatsapp,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () => launch("tel://0106897566"),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "تواصل معنا بالاتصال بنا",
                              style: TextStyle(color: Colors.red, fontSize: 16),
                            ),
                            SizedBox(height: 2),
                            Text("0106897566",
                                style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold))
                          ],
                        ),
                        SizedBox(width: 10),
                        Icon(
                          FontAwesomeIcons.phone,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20)
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  _sendWhatsApp() async {
    var url = "https://wa.me/${0106669586}";
    await canLaunch(url) ? launch(url) : print('No WhatsAPP');
  }
}
