import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:cargopas_driver_v1/app/api_models/addDriver_model/AddDriverRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/addDriver_model/AddDriverResponse.dart';
import 'package:country_list_pick/support/code_country.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../theme/app_colors.dart';

class AddDriverController extends GetxController {
  TextEditingController driverNameController = TextEditingController();
  TextEditingController driverExperienceController = TextEditingController();
  TextEditingController driverEmailController = TextEditingController();
  TextEditingController driverPhoneController = TextEditingController();
  TextEditingController driverPasswordController = TextEditingController();
  TextEditingController dlNumberController = TextEditingController();

  String selectedCountryCode = '';
  void onCountryChange(CountryCode? countryCode) {
    selectedCountry = countryCode!;
    print("code${countryCode.dialCode}");
    print("code${countryCode.code}");
    update();
  }

  CountryCode selectedCountry = CountryCode(dialCode: "+234");
  //imagePickr
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  //imagePickr
  File? frontImage;
  File? backImage;
  bool isImageApiHit = false;
  bool isBackImageApiHit = false;
  RxBool isObscure = true.obs;

  //SignUpApi
  bool isLoading = false;
  AddDriverResponse addDriverResponse = AddDriverResponse();
  addDriverApi() async {
    final request = AddDriverRequest(
        driverDlFrontImage: uploadFrontImageUrl,
        driverDlBackImage: uploadBackImageUrl,
        driverDlNumber: dlNumberController.text,
        driverEmail: driverEmailController.text,
        country_code: selectedCountry.toString(),
        driverExperience: driverExperienceController.text,
        driverName: driverNameController.text,
        driverPassword: driverPasswordController.text,
        phone: driverPhoneController.text);
    print("request---->>>${request.toJson()}");
    var response =
        await DioClient.get().dioPostMethod(ApiUrl.addDriver, request.toJson());
    print("response---->>>${response.toString()}");
    addDriverResponse = AddDriverResponse.fromJson(response!.data);
    if (addDriverResponse.code == 200) {
      log("response---->>>${addDriverResponse.code}");
      Get.back();
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(addDriverResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  //frontImage
  final ImagePicker frontImagePicker = ImagePicker();
  frontImgFromCamera() async {
    try {
      final pickedImage =
          await frontImagePicker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        frontImage = File(pickedImage.path);
        print("selectedImagePath::::$frontImage");
        isImageApiHit = true;
        uploadFrontImage();
        update();
      }
    } catch (e) {
      print("exc::${e.toString()}");
      if (isCameraAccessDenied == true) {
        //  AppSettings.openAppSettings();
        print("isCameraAccessDenied $isCameraAccessDenied");
      }
      isCameraAccessDenied = true;
      update();
    }
  }

  frontImgFromGallery() async {
    if (Platform.isIOS) {
      try {
        final pickedImage =
            await frontImagePicker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          frontImage = File(pickedImage.path);
          print("selectedImagePath::::$frontImage");
          isImageApiHit = true;
          uploadFrontImage();
          update();
        }
      } catch (e) {
        print("exc::${e.toString()}");
        if (isGalleryAccessDenied == true) {
          //  AppSettings.openAppSettings();
          print("isGalleryAccessDenied $isGalleryAccessDenied");
        }
        isGalleryAccessDenied = true;
        update();
      }
    } else {
      await Permission.photos.request().then((value) async {
        if (value.isGranted) {
          final pickedImage =
              await frontImagePicker.pickImage(source: ImageSource.gallery);
          if (pickedImage != null) {
            frontImage = File(pickedImage.path);
            print("selectedImagePath::::$frontImage");
            isImageApiHit = true;
            uploadFrontImage();
            update();
          }
        } else {
          if (isGalleryAccessDenied == true) {
            AppSettings.openAppSettings();
            print("isGalleryAccessDenied $isGalleryAccessDenied");
          }
          isGalleryAccessDenied = true;
        }
        update();
      });
    }
  }

  void frontImgSelectionPicker(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Wrap(
            children: <Widget>[
              ListTile(
                  tileColor: whiteColor,
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Photo Library'),
                  onTap: () {
                    frontImgFromGallery();
                    Navigator.of(context).pop();
                  }),
              ListTile(
                tileColor: whiteColor,
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  frontImgFromCamera();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

  //backImage
  final ImagePicker backImagePicker = ImagePicker();
  backImgFromCamera() async {
    try {
      final pickedImage =
          await backImagePicker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        backImage = File(pickedImage.path);
        print("selectedImagePath::::$backImage");
        isBackImageApiHit = true;
        uploadBackImage();
        update();
      }
    } catch (e) {
      print("exc::${e.toString()}");
      if (isCameraAccessDenied == true) {
        //  AppSettings.openAppSettings();
        print("isCameraAccessDenied $isCameraAccessDenied");
      }
      isCameraAccessDenied = true;
      update();
    }
  }

  backImgFromGallery() async {
    if (Platform.isIOS) {
      try {
        final pickedImage =
            await backImagePicker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          backImage = File(pickedImage.path);
          print("selectedImagePath::::$backImage");
          isBackImageApiHit = true;
          uploadBackImage();
          update();
        }
      } catch (e) {
        print("exc::${e.toString()}");
        if (isGalleryAccessDenied == true) {
          //  AppSettings.openAppSettings();
          print("isGalleryAccessDenied $isGalleryAccessDenied");
        }
        isGalleryAccessDenied = true;
        update();
      }
    } else {
      await Permission.photos.request().then((value) async {
        if (value.isGranted) {
          final pickedImage =
              await backImagePicker.pickImage(source: ImageSource.gallery);
          if (pickedImage != null) {
            backImage = File(pickedImage.path);
            print("selectedImagePath::::$backImage");
            isBackImageApiHit = true;
            uploadBackImage();
            update();
          }
        } else {
          if (isGalleryAccessDenied == true) {
            AppSettings.openAppSettings();
            print("isGalleryAccessDenied $isGalleryAccessDenied");
          }
          isGalleryAccessDenied = true;
        }
        update();
      });
    }
  }

  void backImgSelectionPicker(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Wrap(
            children: <Widget>[
              ListTile(
                  tileColor: whiteColor,
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Photo Library'),
                  onTap: () {
                    backImgFromGallery();
                    Navigator.of(context).pop();
                  }),
              ListTile(
                tileColor: whiteColor,
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  backImgFromCamera();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

  //fileUpload
  String? uploadFrontImageUrl;
  String? uploadBackImageUrl;
  UploadImageResponse uploadImageResponse = UploadImageResponse();

  Future<void> uploadFrontImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };

    if (frontImage != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          frontImage!.readAsBytes().asStream(),
          frontImage!.lengthSync(),
          filename: frontImage!.path,
        ),
      );
    }
    request.headers.addAll(headers);
    final response = await request.send();
    var responseData = await response.stream.toBytes();
    var responseString = String.fromCharCodes(responseData);
    uploadImageResponse =
        UploadImageResponse.fromJson(jsonDecode(responseString));
    if (uploadImageResponse.code == 200) {
      isImageApiHit = false;
      uploadFrontImageUrl = uploadImageResponse.body?[0] ?? "";
      // changeProfileApi();
      print("response:::${uploadImageResponse.body}");
    } else {
      isImageApiHit = false;
    }
    update();
  }

  Future<void> uploadBackImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };

    if (backImage != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          backImage!.readAsBytes().asStream(),
          backImage!.lengthSync(),
          filename: backImage!.path,
        ),
      );
    }
    request.headers.addAll(headers);
    final response = await request.send();
    var responseData = await response.stream.toBytes();
    var responseString = String.fromCharCodes(responseData);
    uploadImageResponse =
        UploadImageResponse.fromJson(jsonDecode(responseString));
    if (uploadImageResponse.code == 200) {
      isBackImageApiHit = false;
      uploadBackImageUrl = uploadImageResponse.body?[0] ?? "";
      print("response:::${uploadImageResponse.body}");
    } else {
      isBackImageApiHit = false;
    }
    update();
  }
}
