import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/labeled_bottom_sheet.dart';
import 'package:beauty_salon/src/MainWidgets/register_text_field.dart';
import 'package:flutter/material.dart';

class SearchBottomSheet {
  show({BuildContext context}) {
    return showModalBottomSheet(
        backgroundColor: Colors.black12,
        context: context,
        builder: (_) {
          bool select = false;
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
                    "بحث",
                    style: TextStyle(
                        fontSize: 20,
                        color: Theme.of(context).accentColor,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                StatefulBuilder(
                  builder: (c, setState) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              InkWell(
                                child: Container(
                                  width: MediaQuery.of(context).size.width / 3,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color:
                                              Theme.of(context).primaryColor),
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
                                            color: !select
                                                ? Colors.white
                                                : Colors.black,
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
                                      border: Border.all(
                                          color:
                                              Theme.of(context).primaryColor),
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
                                            color: select
                                                ? Colors.white
                                                : Colors.black,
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
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 10.0, top: 10),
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
                            padding:
                                const EdgeInsets.only(right: 10.0, top: 10),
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
                            padding:
                                const EdgeInsets.only(right: 10.0, top: 10),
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
                            padding:
                                const EdgeInsets.only(right: 10.0, top: 10),
                            child: Text(
                              "المساحة",
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                  fontSize: 17,
                                  color: Theme.of(context).accentColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            textDirection: TextDirection.rtl,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width / 2.2,
                                child: RegisterTextField(
                                  onChange: (v) {},
                                  hint: "من",
                                  hintStyle: TextStyle(
                                      color: Colors.grey, fontSize: 14),
                                  type: TextInputType.number,
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width / 2.2,
                                child: RegisterTextField(
                                  onChange: (v) {},
                                  hint: "الي",
                                  type: TextInputType.number,
                                  hintStyle: TextStyle(
                                      color: Colors.grey, fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 10.0, top: 10),
                            child: Text(
                              "السعر",
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                  fontSize: 17,
                                  color: Theme.of(context).accentColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            textDirection: TextDirection.rtl,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width / 2.2,
                                child: RegisterTextField(
                                  onChange: (v) {},
                                  hint: "من",
                                  hintStyle: TextStyle(
                                      color: Colors.grey, fontSize: 14),
                                  type: TextInputType.number,
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width / 2.2,
                                child: RegisterTextField(
                                  onChange: (v) {},
                                  hint: "الي",
                                  type: TextInputType.number,
                                  hintStyle: TextStyle(
                                      color: Colors.grey, fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                CustomBtn(
                  heigh: 45,
                  text: "ابحث",
                  onTap: () {
                    Navigator.pop(context);
                  },
                  txtColor: Colors.white,
                )
              ],
            ),
          );
        });
  }
}
