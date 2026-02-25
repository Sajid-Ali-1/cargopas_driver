import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:country_list_pick/support/code_country.dart';
import 'package:http/http.dart' as http;

import 'package:cargopas_driver_v1/app/api_models/fileUpload_model/uploadimageResponse.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/editDriver_model/EditDriverRequest.dart';
import '../../api_models/editDriver_model/EditDriverResponse.dart';
import '../../api_models/getDriverDetails_model/GetDriverDetailResponse.dart';
import '../../theme/app_colors.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class EditDriverController extends GetxController {
  GetDriverDetailResponse getDriverDetailResponse = GetDriverDetailResponse();
  String selectedCountryCode = '';
  void onCountryChange(CountryCode? countryCode) {
    selectedCountry = countryCode!;
    print("code${countryCode.dialCode}");
    print("code${countryCode.code}");
    update();
  }

  CountryCode selectedCountry = CountryCode(dialCode: "+27");
  var driverData = Get.arguments;
  //imagePickr
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  //imagePickr

  File? frontImage;
  File? backImage;
  bool isImageApiHit = false;
  bool isBackImageApiHit = false;
  @override
  void onInit() {
    getDriverDetailResponse = driverData;
    print("driverData${getDriverDetailResponse.body?.country_code}");
    driverNameController.text = getDriverDetailResponse.body?.firstName ?? "";
    driverExperienceController.text =
        getDriverDetailResponse.body?.driverDetails?.driverExperience ?? "";
    driverEmailController.text = getDriverDetailResponse.body?.email ?? "";
    phoneController.text = getDriverDetailResponse.body?.phone ?? "";
    dlNumberController.text =
        getDriverDetailResponse.body?.driverDetails?.driverDlNumber ?? "";
    super.onInit();
  }

  TextEditingController driverNameController = TextEditingController();
  TextEditingController driverExperienceController = TextEditingController();
  TextEditingController driverEmailController = TextEditingController();
  TextEditingController driverPasswordController = TextEditingController();
  TextEditingController dlNumberController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  bool isLoading = false;
  EditDriverResponse editDriverResponse = EditDriverResponse();
  editDriverApi() async {
    final request = EditDriverRequest(
      driverId: getDriverDetailResponse.body?.id.toString() ?? "",
      country_code: selectedCountry.code == null
          ? getDriverDetailResponse.body?.country_code
          : selectedCountry.toString(),
      driver_experience: driverExperienceController.text.isEmpty == true
          ? getDriverDetailResponse.body?.driverDetails?.driverExperience
          : driverExperienceController.text,
      firstName: driverNameController.text.isEmpty == true
          ? getDriverDetailResponse.body?.firstName
          : driverNameController.text,
      driverDlNumber: dlNumberController.text.isEmpty == true
          ? getDriverDetailResponse.body?.driverDetails?.driverDlNumber
          : dlNumberController.text,
      driverDlBackImage: backImage == null
          ? getDriverDetailResponse.body?.driverDetails?.driverDlBackImage
          : uploadBackImageUrl,
      driverDlFrontImage: frontImage == null
          ? getDriverDetailResponse.body?.driverDetails?.driverDlFrontImage
          : uploadFrontImageUrl,
      phone: phoneController.text.isEmpty == true
          ? getDriverDetailResponse.body?.phone
          : phoneController.text,
    );
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.editDriver, request.toJson());
    print("response---->>>${response.toString()}");
    editDriverResponse = EditDriverResponse.fromJson(response!.data);
    if (editDriverResponse.code == 200) {
      log("response---->>>${editDriverResponse.code}");
      DioClient.get().toast(editDriverResponse.message.toString());
      Get.back();
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(editDriverResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  UploadImageResponse uploadImageResponse = UploadImageResponse();

  //frontImage
  final ImagePicker frontImagePicker = ImagePicker();
  frontImgFromCamera() async {
    try {
      final pickedImage =
          await frontImagePicker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        frontImage = File(pickedImage.path);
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

  String? uploadFrontImageUrl;
  String? uploadBackImageUrl;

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
