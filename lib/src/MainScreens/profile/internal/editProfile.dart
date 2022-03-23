import 'dart:io';
import 'package:beauty_salon/src/Helpers/Widgets/ImagePicker/image_picker_handler.dart';
import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/defaultAppbar.dart';
import 'package:beauty_salon/src/MainWidgets/networkImage.dart';
import 'package:beauty_salon/src/MainWidgets/register_text_field.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:beauty_salon/src/provider/auth/authProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'editPassword.dart';

class EditProfile extends StatefulWidget {
  @override
  _EditProfileState createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile>
    with TickerProviderStateMixin, ImagePickerListener {
  ImageProvider imageProvider = AssetImage("assets/avatar.jpg");

  File _image;

  AnimationController _controller;
  ImagePickerHandler imagePicker;

  @override
  void initState() {
    _controller = new AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    imagePicker = new ImagePickerHandler(
        this, _controller, Color.fromRGBO(12, 169, 149, 1));
    imagePicker.init();
    super.initState();
  }

  final _form = GlobalKey<FormState>();
  bool autoError = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: defaultSimpleAppBar(title: "حسابي", context: context),
        body: Consumer<AuthProvider>(builder: (context, editProfile, child) {
          return Form(
              key: _form,
              autovalidateMode: autoError
                  ? AutovalidateMode.always
                  : AutovalidateMode.disabled,
              child: Container(
                child: ListView(
                  shrinkWrap: true,
                  physics: ScrollPhysics(),
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: InkWell(
                          onTap: () => imagePicker.showDialog(context),
                          child: _image == null
                              ? Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(3.0),
                                    child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        child: CustomImageNetwork(
                                          image:
                                              "https://eitrawmaterials.eu/wp-content/uploads/2016/09/person-icon.png",
                                        )),
                                  ),
                                )
                              : Container(
                                  child: CircleAvatar(
                                    radius: 60,
                                    backgroundImage: Image.file(_image).image,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    RegisterTextField(
                      init: "${NetworkUtil.userModel.data[0].fullName}",
                      hint: "اسم المستخدم",
                      type: TextInputType.text,
                      onChange: (v) => editProfile.editName = v,
                    ),
                    SizedBox(height: 20),
                    RegisterTextField(
                      init: "${NetworkUtil.userModel.data[0].email}",
                      hint: 'الايميل',
                      type: TextInputType.text,
                      onChange: (v) => editProfile.editEmail = v,
                    ),
                    SizedBox(height: 10),
                    CustomBtn(
                      txtColor: Colors.white,
                      onTap: () {
                        setState(() => autoError = true);
                        final isValid = _form.currentState.validate();
                        if (!isValid) {
                          return;
                        }
                        _form.currentState.save();
                        // editProfile.editUserData();
                      },
                      heigh: 45,
                      color: Theme.of(context).primaryColor,
                      text: "تعديل بيانات المستخدم",
                    ),
                    SizedBox(height: 10),
                    RegisterTextField(
                      hint: 'رقم الجوال',
                      init: "${NetworkUtil.userModel.data[0].phone}",
                      onChange: (v) => editProfile.newPhone = v,
                    ),
                    SizedBox(height: 10),
                    CustomBtn(
                      txtColor: Colors.white,
                      onTap: () {
                        editProfile.changePhone();
                      },
                      heigh: 45,
                      color: Theme.of(context).primaryColor,
                      text: 'تعديل رقم الجوال',
                    ),
                    SizedBox(height: 10),
                    SizedBox(height: 5),
                    EditPassword()
                  ],
                ),
              ));
        }));
  }

  @override
  userImage(File _image) {
    setState(() {
      this._image = _image;
    });
  }
}
