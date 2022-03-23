import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:beauty_salon/src/MainWidgets/details_text_field_no_img.dart';
import 'package:beauty_salon/src/MainWidgets/labeled_bottom_sheet.dart';
import 'package:beauty_salon/src/MainWidgets/multyImagePicker.dart';
import 'package:beauty_salon/src/MainWidgets/register_text_field.dart';
import 'package:beauty_salon/src/MainWidgets/terms_dialog.dart';
import 'package:flutter/material.dart';

class CreateProduct extends StatefulWidget {
  @override
  _CreateProductState createState() => _CreateProductState();
}

class _CreateProductState extends State<CreateProduct> {
  bool select = false;
  List<Future> type = [
    Future(title: "جراج", check: false),
    Future(title: "كابل تليفون", check: false),
    Future(title: "انترنت", check: false),
    Future(title: "غاز طبيعى", check: false),
    Future(title: "مكيف", check: false),
  ];
  bool _accept = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: defaultSimpleAppBar(context: context, title: "إضافة عقار"),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () => setState(() => select = !select),
                  child: Container(
                    width: MediaQuery.of(context).size.width / 3,
                    decoration: BoxDecoration(
                        border:
                            Border.all(color: Theme.of(context).primaryColor),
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
                        border:
                            Border.all(color: Theme.of(context).primaryColor),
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
            RegisterTextField(
                hint: "العنوان",
                onChange: (v) {},
                type: TextInputType.text,
                padding: 10),
            SizedBox(height: 10),
            DetailsTextFieldNoImg(
              onChange: (v) {},
              hint: "تفاصيل العقار",
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: MultiImagePickerBtn(onChangeFile: (v) {}),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10.0, top: 10),
              child: Text(
                "نوع العقار",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            LabeledBottomSheet(
              data: [BottomSheetModel(name: "عقار", id: 1)],
              label: "نوع العقار",
              onChange: (v) {},
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 10.0, top: 10),
              child: Text(
                "المدينة",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            LabeledBottomSheet(
              data: [BottomSheetModel(name: "القاهرة", id: 1)],
              label: "المدينه",
              onChange: (v) {},
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 10.0, top: 10),
              child: Text(
                "المنطقة",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            LabeledBottomSheet(
              data: [BottomSheetModel(name: "المعادى", id: 1)],
              label: "المنطقة",
              onChange: (v) {},
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 10.0, top: 10),
              child: Text(
                "نوع التشطيب",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            LabeledBottomSheet(
              data: [BottomSheetModel(name: "سوبر لوكس", id: 1)],
              label: "سوبر لوكس",
              onChange: (v) {},
            ),
            SizedBox(height: 20),
            Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 2.2,
                  child: RegisterTextField(
                    onChange: (v) {},
                    hint: "المساحة",
                    type: TextInputType.number,
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width / 2.2,
                  child: RegisterTextField(
                    onChange: (v) {},
                    hint: "السعر",
                    type: TextInputType.number,
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 2.2,
                  child: RegisterTextField(
                    onChange: (v) {},
                    hint: "عدد غرف النوم",
                    type: TextInputType.number,
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width / 2.2,
                  child: RegisterTextField(
                    onChange: (v) {},
                    hint: "عدد الحمامات",
                    type: TextInputType.number,
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 2.2,
                  child: RegisterTextField(
                    onChange: (v) {},
                    hint: "عدد المطابخ",
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                    type: TextInputType.number,
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width / 2.2,
                  child: RegisterTextField(
                    onChange: (v) {},
                    hint: "الطابق",
                    type: TextInputType.number,
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 10.0, top: 10),
              child: Text(
                "المميزات",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: GridView.count(
                    crossAxisCount: 3,
                    childAspectRatio: 3.5,
                    mainAxisSpacing: 1.0,
                    crossAxisSpacing: 0.0,
                    shrinkWrap: true,
                    primary: false,
                    physics: NeverScrollableScrollPhysics(),
                    children: type.map((category) {
                      return InkWell(
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Checkbox(
                                  value: category.check,
                                  onChanged: (v) {
                                    setState(() {
                                      category.check = !category.check;
                                    });
                                  }),
                              SizedBox(width: 5),
                              Text(
                                "${category.title}",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Theme.of(context).primaryColor),
                              )
                            ],
                          ),
                        ),
                      );
                    }).toList()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10.0, top: 10),
              child: Text(
                "التواصل المباشر",
                textAlign: TextAlign.end,
                style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).accentColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Theme(
              data: ThemeData(unselectedWidgetColor: Colors.white),
              child: CheckboxListTile(
                contentPadding: EdgeInsets.all(10.0),
                value: _accept,
                onChanged: (value) {
                  setState(() {
                    _accept = !_accept;
                  });
                },
                activeColor: Theme.of(context).primaryColor,
                checkColor: Colors.white,
                dense: true,
                title: InkWell(
                  onTap: () => TermsDialog().show(
                      contant:
                          "في حالة التواصل المباشر مع العميل سيتم دفع رسوم للتواصل"),
                  child: Text(
                    'التواصل المباشر مع العميل',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            CustomBtn(
              text: "اضافة",
              onTap: () {},
              txtColor: Colors.white,
            )
          ],
        ),
      ),
    );
  }
}

class Future {
  bool check;
  String title;
  Future({this.title, this.check});
}
