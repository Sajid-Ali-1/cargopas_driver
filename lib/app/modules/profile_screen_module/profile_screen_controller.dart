import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:cargopas_driver_v1/app/api_models/editProfile_model/EditUserProfileRequest.dart';
import 'package:http/http.dart' as http;

import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/changePassword_model/ChangePasswordRequest.dart';
import '../../api_models/changePassword_model/ChangePasswordResponse.dart';
import '../../api_models/companyProfile_model/CompanyProfileResponse.dart';
import '../../api_models/editProfile_model/EditUserProfileResponse.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../api_models/individualProfile_model/IndividualProfileResponse.dart';
import '../../api_models/otpVerify_model/OtpVerificationResponse.dart';
import '../../helper_widgets/initialHelper.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';

/// GetX Template Generator - fb.com/htngu.99
///

class ProfileScreenController extends GetxController {
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;

  bool isInsaurenceTap = false;
  bool isW9DocmentTap = false;
  bool isNoticeOfAssignmentTap = false;
  bool isMcDotTap = false;
  bool isImageApiHit = false;

  RxBool isObscure = true.obs;
  RxBool isOldPassObscure = true.obs;
  RxBool isConfirmObscure = true.obs;
  final passwordFormKey = GlobalKey<FormState>();
  bool userInteraction = false;
  RxBool isPassLoading = false.obs;
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  File? image;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    getMyDetailsApi();
    super.onInit();
  }

  imgFromCamera() async {
    try {
      final pickedImage = await _picker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        image = File(pickedImage.path);
        uploadprofileImage();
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
          image = File(pickedImage.path);
        }
        uploadprofileImage();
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
            image = File(pickedImage.path);
            uploadprofileImage();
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

  String? profileImageUrl;
  UploadImageResponse uploadImageResponse = UploadImageResponse();

  Future<void> uploadprofileImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };
    if (image != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          image!.readAsBytes().asStream(),
          image!.lengthSync(),
          filename: image!.path,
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
      profileImageUrl = uploadImageResponse.body?[0] ?? "";
      if (isImageApiHit == true) {
        DioClient.get().toast("Loading...");
        return;
      } else {
        editUserProfileApi();
      }
      print("response:::${uploadImageResponse.body}");
    } else {
      isImageApiHit = false;
    }
    update();
  }

  //getDetailApi
  IndividualProfileResponse individualProfileResponse =
      IndividualProfileResponse();
  CompanyProfileResponse companyProfileResponse = CompanyProfileResponse();

  Future<void> getMyDetailsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.userProfile);
    individualProfileResponse =
        IndividualProfileResponse.fromJson(response!.data);
    companyProfileResponse = CompanyProfileResponse.fromJson(response.data);
    log("getIndividualDriver::::${individualProfileResponse.toJson()}");
    log("getCompany::::${companyProfileResponse.toJson()}");
    if (individualProfileResponse.code == 200) {
      print("SUCCESS");
    }
    update();
  }

  //SignUpApi
  bool isLoading = false;
  EditUserProfileResponse editUserProfileResponse = EditUserProfileResponse();
  editUserProfileApi() async {
    final request = EditUserProfileRequest(
      firstName: InitialTypeHelper.type == 1
          ? companyProfileResponse.body?.companyName ?? ""
          : individualProfileResponse.body?.firstName ?? "",
      lastName: InitialTypeHelper.type == 1
          ? companyProfileResponse.body?.companyName ?? ""
          : individualProfileResponse.body?.lastName ?? "",
      country_code: InitialTypeHelper.type == 1
          ? companyProfileResponse.body?.country_code ?? ""
          : individualProfileResponse.body?.country_code ?? "",
      email: InitialTypeHelper.type == 1
          ? companyProfileResponse.body?.email ?? ""
          : individualProfileResponse.body?.email ?? "",
      phone: InitialTypeHelper.type == 1
          ? companyProfileResponse.body?.phone ?? ""
          : individualProfileResponse.body?.phone ?? "",
      profile: profileImageUrl,
    );
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.editUserProfile, request.toJson());
    print("response---->>>${response.toString()}");
    editUserProfileResponse = EditUserProfileResponse.fromJson(response!.data);
    if (editUserProfileResponse.code == 200) {
      log("response---->>>${editUserProfileResponse.code}");
      DioClient.get().toast("Image updated successfully");
      print("SUCCESS}");

      isLoading = false;
      update();
    } else {
      DioClient.get().toast(editUserProfileResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  ChangePasswordResponse changePasswordResponse = ChangePasswordResponse();
  changePasswordApi() async {
    try {
      final request = ChangePasswordRequest(
          newPassword: passwordController.text,
          oldPassword: oldPasswordController.text);
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.changePassword, request.toJson());
      print("response---->>>${response.toString()}");
      changePasswordResponse = ChangePasswordResponse.fromJson(response!.data);
      if (changePasswordResponse.code == 200) {
        Get.back();
        oldPasswordController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        log("response---->>>${changePasswordResponse.code}");
        DioClient.get().toast("Password changed successfully");
        print("SUCCESS}");

        isPassLoading.value = false;
        update();
      } else {
        DioClient.get().toast(changePasswordResponse.message.toString());
        isPassLoading.value = false;
        update();
      }
    } catch (e) {
      Timer(const Duration(seconds: 1), () {
        isPassLoading.value = false;
        update();
      });
      //DioClient.get().toAst(loginResponse.message.toString());
    }
  }

  OtpVerificationResponse otpVerificationResponse = OtpVerificationResponse();
  Future<void> deleteAccountApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.deleteAccount);
    otpVerificationResponse = OtpVerificationResponse.fromJson(response!.data);
    if (otpVerificationResponse.code == 200) {
      DioClient.get().toast(otpVerificationResponse.message.toString());
      Get.back();
      await PreferenceManager.get().preferenceClear();
      await PreferenceManager.get().setMainOnBoardValue(true);
      Get.offAllNamed(Routes.LOGIN_SCREEN);
      isLoading = false;
    } else {
      isLoading = false;
    }
    update();
  }
}
