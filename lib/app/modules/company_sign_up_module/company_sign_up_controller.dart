import 'dart:convert';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;

import 'package:app_settings/app_settings.dart';
import 'package:cargopas_driver_v1/app/api_models/companySignUp_model/companySignUpRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/companySignUp_model/companySignUpResponse.dart';
import 'package:country_list_pick/support/code_country.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';

class CompanySignUpController extends GetxController {
  TextEditingController companyNameController = TextEditingController();
  TextEditingController licenseController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  String selectedCountryCode = '';
  void onCountryChange(CountryCode? countryCode) {
    selectedCountry = countryCode!;
    print("code${countryCode.dialCode}");
    print("code${countryCode.code}");
    update();
  }

  @override
  void onInit() async {
    await FirebaseMessaging.instance.getAPNSToken().then((value) async {
      print("APNS TOKEN:::${value.toString()}");
      await FirebaseMessaging.instance.getToken().then((token) {
        print("FCM TOKEN::::$token");
        deviceToken = token.toString();
        update();
      });
    });

    super.onInit();
  }

  String deviceToken = "";
  CountryCode selectedCountry = CountryCode(dialCode: "+234");
  bool checkBoxValue = false;
  RxBool isObscure = true.obs;
  RxBool isComfirmPassObscure = true.obs;
  //SignUpApi
  bool isLoading = false;
  CompanySignUpResponse companySignUpResponse = CompanySignUpResponse();
  companySignUpApi() async {
    final request = CompanySignUpRequest(
      companyName: companyNameController.text,
      companyRegisterLicense: licenseController.text,
      country_code: selectedCountry.toString(),
      email: emailController.text,
      device_token: deviceToken,
      device_type: Platform.isAndroid ? "android" : "ios",
      type: 1,
      phone: phoneController.text,
      password: passwordController.text,
      business_registration: businessRegistrationImageUrl,
    );
    print("request---->>>${request.toJson()}");
    var response =
        await DioClient.get().dioPostMethod(ApiUrl.signUp, request.toJson());
    print("response---->>>${response.toString()}");
    companySignUpResponse = CompanySignUpResponse.fromJson(response!.data);
    if (companySignUpResponse.code == 200) {
      print("response---->>>${companySignUpResponse.code}");
      String token = companySignUpResponse.body?.token ?? "";
      InitialTypeHelper.type = companySignUpResponse.body?.user?.type;
      print("type::::${InitialTypeHelper.type}");
      PreferenceManager.get().setAccessToken(token);
      Get.toNamed(Routes.SIGN_UP_VERIFICATION, arguments: emailController.text);
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(companySignUpResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  final ImagePicker _picker = ImagePicker();
  String? selectedImagePath;
  File? businessRegistrationImage;
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  bool isbusinessRegistrationApiHit = false;
  imgFromCamera() async {
    try {
      final pickedImage = await _picker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
            pickedImage.path.toLowerCase().endsWith('.jpeg')) {
          businessRegistrationImage = File(pickedImage.path);
          print("selectedImagePath::::${pickedImage.path}");
          List<String> pathComponents = pickedImage.path.split('/');
          String fileNameWithExtension = pathComponents.last;
          selectedImagePath = fileNameWithExtension.split('.').first;
          print("selectedImagePath::::$selectedImagePath");
          isbusinessRegistrationApiHit = true;
          uploadBuisnessImage();
          update();
        } else {
          DioClient.get().toast("Please select a jpg or jpeg file ");
          // Show an error message or handle the case when the selected file is not jpg/jpeg
          print("Invalid file format. Please select a jpg or jpeg file.");
        }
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

  imgFromGallery() async {
    if (Platform.isIOS) {
      try {
        final pickedImage =
            await _picker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
              pickedImage.path.toLowerCase().endsWith('.jpeg')) {
            businessRegistrationImage = File(pickedImage.path);
            // Extract the word before the file extension
            List<String> pathComponents = pickedImage.path.split('/');
            String fileNameWithExtension = pathComponents.last;
            selectedImagePath = fileNameWithExtension.split('.').first;
            isbusinessRegistrationApiHit = true;
            uploadBuisnessImage();
            update();
            print("selectedImagePath::::$selectedImagePath");
          } else {
            DioClient.get().toast("Please select a jpg or jpeg file ");
            // Show an error message or handle the case when the selected file is not jpg/jpeg
            print("Invalid file format. Please select a jpg or jpeg file.");
          }
        }
        update();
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
              await _picker.pickImage(source: ImageSource.gallery);
          if (pickedImage != null) {
            if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
                pickedImage.path.toLowerCase().endsWith('.jpeg')) {
              businessRegistrationImage = File(pickedImage.path);
              // Extract the word before the file extension
              List<String> pathComponents = pickedImage.path.split('/');
              String fileNameWithExtension = pathComponents.last;
              selectedImagePath = fileNameWithExtension.split('.').first;
              isbusinessRegistrationApiHit = true;
              uploadBuisnessImage();
              update();
              print("selectedImagePath::::$selectedImagePath");
            } else {
              DioClient.get().toast("Please select a jpg or jpeg file ");
              // Show an error message or handle the case when the selected file is not jpg/jpeg
              print("Invalid file format. Please select a jpg or jpeg file.");
            }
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

  void showPicker(context) {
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
                    imgFromGallery();
                    Navigator.of(context).pop();
                  }),
              ListTile(
                tileColor: whiteColor,
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  imgFromCamera();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

  String? businessRegistrationImageUrl;
  UploadImageResponse uploadImageResponse = UploadImageResponse();

  Future<void> uploadBuisnessImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };

    if (businessRegistrationImage != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          businessRegistrationImage!.readAsBytes().asStream(),
          businessRegistrationImage!.lengthSync(),
          filename: businessRegistrationImage!.path,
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
      isbusinessRegistrationApiHit = false;
      businessRegistrationImageUrl = uploadImageResponse.body?[0] ?? "";
      // if(mcDotImage!=null &&insauranceImageUrl!=null&&w9DocumentImage!=null&& noticeOfAssignmentImage==null ){
      //   print("apihit");
      // }
      // else if(mcDotImage!=null &&insauranceImageUrl!=null&&w9DocumentImage!=null&& noticeOfAssignmentImage!=null ){
      //   print("apihitwithoption");
      // }
      print("response:::${uploadImageResponse.body}");
    } else {
      isbusinessRegistrationApiHit = false;
    }
    update();
  }
}
