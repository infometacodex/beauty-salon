import 'package:beauty_salon/src/MainWidgets/customBtn.dart';
import 'package:beauty_salon/src/MainWidgets/register_secure_text_field.dart';
import 'package:beauty_salon/src/provider/auth/authProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditPassword extends StatefulWidget {
  @override
  _EditPasswordState createState() => _EditPasswordState();
}

class _EditPasswordState extends State<EditPassword> {
  final _form = GlobalKey<FormState>();
  bool autoError = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder: (context, editPass, child) {
      return Stack(
        children: <Widget>[
          Form(
            key: _form,
            autovalidateMode:
                autoError ? AutovalidateMode.always : AutovalidateMode.disabled,
            child: ListView(
              shrinkWrap: true,
              physics: ScrollPhysics(),
              children: <Widget>[
                RegisterSecureTextField(
                  label: "كلمة المرور",
                  onChange: (v) => editPass.oldPassword = v,
                ),
                SizedBox(height: 20),
                RegisterSecureTextField(
                  label: 'كلمة المرور الجديده',
                  onChange: (v) => editPass.password = v,
                ),
                SizedBox(height: 20),
                RegisterSecureTextField(
                  label: 'تاكيد كلمة المرور الجديده',
                  onChange: (v) => editPass.passwordConfirmation = v,
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: CustomBtn(
                    txtColor: Colors.white,
                    onTap: () {
                      setState(() => autoError = true);
                      final isValid = _form.currentState.validate();
                      if (!isValid) {
                        return;
                      }
                      _form.currentState.save();
                      // editPass.changePassword();
                    },
                    heigh: 45,
                    color: Theme.of(context).primaryColor,
                    text: 'تعديل',
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      );
    });
  }
}
