import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'image_picker_dialog.dart';

class ImagePickerHandler {
  late ImagePickerDialog imagePicker;
  late AnimationController _controller;
  late ImagePickerListener _listener;
  late Color tabColor;

  ImagePickerHandler(this._listener, this._controller, this.tabColor);

  openCamera() async {
    imagePicker.dismissDialog();
    var image = await ImagePicker().pickImage(source: ImageSource.camera);
    if (image != null) {
      cropImage(File(image.path));
    }
  }

  openGallery() async {
    imagePicker.dismissDialog();
    var image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      cropImage(File(image.path));
    }
  }

  void init() {
    imagePicker = new ImagePickerDialog(this, _controller);
    imagePicker.initState();
  }

  Future cropImage(File image) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: image.path,
        maxWidth: 512,
        maxHeight: 512,
        uiSettings: [
          AndroidUiSettings(
              cropStyle: CropStyle.circle,
              toolbarTitle: 'Cropper',
              toolbarColor: tabColor,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false,
              aspectRatioPresets: [
                CropAspectRatioPreset.square,
                CropAspectRatioPreset.ratio3x2,
                CropAspectRatioPreset.original,
                CropAspectRatioPreset.ratio4x3,
                CropAspectRatioPreset.ratio16x9,
              ]),
          IOSUiSettings(
            cropStyle: CropStyle.circle,
            minimumAspectRatio: 1.0,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          )
        ]);
    if (croppedFile != null) {
      _listener.userImage(File(croppedFile.path));
    }
  }

  showDialog(BuildContext context) {
    imagePicker.getImage(context);
  }
}

abstract class ImagePickerListener {
  userImage(File _image);
}
