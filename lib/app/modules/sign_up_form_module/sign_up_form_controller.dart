import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:cargopas_driver_v1/app/api_models/getTruckType_model/GetTruckTypeResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/individualSignUp_model/individualSignUpRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/individualSignUp_model/individualSignUpResponse.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:country_list_pick/support/code_country.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';

class SignUpFormController extends GetxController {
  RxBool isObscure = true.obs;
  RxBool isConfirmObscure = true.obs;
  @override
  void onInit() async {
    getMyTrucksApi();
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
  List<Step> steps = [
    const Step(title: Text(''), content: Text('')),
    const Step(title: Text(''), content: Text('')),
    const Step(title: Text(''), content: Text('')),
  ];
  String selectedCountryCode = '';
  void onCountryChange(CountryCode? countryCode) {
    selectedCountry = countryCode!;
    print("code${countryCode.dialCode}");
    print("code${countryCode.code}");
    update();
  }

  CountryCode selectedCountry = CountryCode(dialCode: "+234");
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController truckNumberController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController lengthController = TextEditingController();
  TextEditingController widthController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController dlNumberController = TextEditingController();

  int currentStep = 0;
  //imagePickr
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  //imagePickr

  bool isImageApiHit = false;
  bool isBackImageApiHit = false;
  File? frontImage;
  File? backImage;
  bool checkBoxValue = false;

  ///TruckTypeApi
  bool isTruckType = false;
  List<String> truckTypeList = [];
  GetTruckTypeResponse getTruckTypeResponse = GetTruckTypeResponse();

  Future<void> getMyTrucksApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.getTruckType);
    getTruckTypeResponse = GetTruckTypeResponse.fromJson(response!.data);
    log("getMyTruckResponse::::${getTruckTypeResponse.toJson()}");
    if (getTruckTypeResponse.code == 200) {
      getTruckTypeResponse.body?.forEach((element) {
        truckTypeList.add(element.name.toString());
      });
      print("truckTypeList$truckTypeList");
    }
    update();
  }

  //truckimagesList
  final ImagePicker truckpicker = ImagePicker();
  List<XFile>? imageFileList = [];
  imgFromCameraTruck() async {
    try {
      final XFile? pickedImage = await truckpicker.pickImage(
        source: ImageSource.camera,
      );

      if (pickedImage != null) {
        imageFileList!.add(pickedImage);
        print("Image List: ${imageFileList.toString()}");
        isImageApiHit = true;
        uploadtruckImage();
        update();
      }
    } catch (e) {
      print("exc::${e.toString()}");

      if (e is PlatformException && e.code == 'multiple_request') {
        // Handle the 'multiple_request' exception
        // Avoid re-opening the camera if the request is cancelled due to a second request
      } else {
        // Handle other exceptions
        if (isCameraAccessDenied == true) {
          //  AppSettings.openAppSettings();
          print("isCameraAccessDenied $isCameraAccessDenied");
        }
        isCameraAccessDenied = true;
        update();
      }
    }
  }

  imgFromGalleryTruck() async {
    if (Platform.isIOS) {
      try {
        final List<XFile> selectedImages = await truckpicker.pickMultiImage();
        if (selectedImages.isNotEmpty) {
          if (imageFileList?.length == 9) {
            imageFileList!.addAll(selectedImages.take(1));
          } else if (imageFileList?.length == 8) {
            imageFileList!.addAll(selectedImages.take(2));
          } else if (imageFileList?.length == 7) {
            imageFileList!.addAll(selectedImages.take(3));
          } else if (imageFileList?.length == 6) {
            imageFileList!.addAll(selectedImages.take(4));
          } else if (imageFileList?.length == 5) {
            imageFileList!.addAll(selectedImages.take(5));
          } else if (imageFileList?.length == 4) {
            imageFileList!.addAll(selectedImages.take(6));
          } else if (imageFileList?.length == 3) {
            imageFileList!.addAll(selectedImages.take(7));
          } else if (imageFileList?.length == 2) {
            imageFileList!.addAll(selectedImages.take(8));
          } else if (imageFileList?.length == 1) {
            imageFileList!.addAll(selectedImages.take(9));
          } else {
            imageFileList!.addAll(selectedImages.take(10));
          }
        }
        isImageApiHit = true;
        uploadtruckImage();
        print("Image List: ${imageFileList.toString()}");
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
        print("value:::::$value");
        if (value.isGranted) {
          final List<XFile> selectedImages = await truckpicker.pickMultiImage();
          if (selectedImages.isNotEmpty) {
            if (imageFileList?.length == 9) {
              imageFileList!.addAll(selectedImages.take(1));
            } else if (imageFileList?.length == 8) {
              imageFileList!.addAll(selectedImages.take(2));
            } else if (imageFileList?.length == 7) {
              imageFileList!.addAll(selectedImages.take(3));
            } else if (imageFileList?.length == 6) {
              imageFileList!.addAll(selectedImages.take(4));
            } else if (imageFileList?.length == 5) {
              imageFileList!.addAll(selectedImages.take(5));
            } else if (imageFileList?.length == 4) {
              imageFileList!.addAll(selectedImages.take(6));
            } else if (imageFileList?.length == 3) {
              imageFileList!.addAll(selectedImages.take(7));
            } else if (imageFileList?.length == 2) {
              imageFileList!.addAll(selectedImages.take(8));
            } else if (imageFileList?.length == 1) {
              imageFileList!.addAll(selectedImages.take(9));
            } else {
              imageFileList!.addAll(selectedImages.take(10));
            }
          }
          isImageApiHit = true;
          uploadtruckImage();
          print("Image List: ${imageFileList.toString()}");
          update();
        } else {
          if (isGalleryAccessDenied == true) {
            //  AppSettings.openAppSettings();
            print("isGalleryAccessDenied $isGalleryAccessDenied");
          }
          isGalleryAccessDenied = true;
        }
        update();
      });
    }
  }

  void showPickerTruck(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: 16.h,
            color: Colors.white,
            child: Wrap(
              children: <Widget>[
                ListTile(
                    tileColor: Colors.white,
                    leading: const Icon(Icons.photo_library),
                    title: const Text('Photo Library'),
                    onTap: () {
                      if (imageFileList?.length == 10) {
                        DioClient.get()
                            .toast("You can only add up to 10 images");
                        Navigator.of(context).pop();
                        return;
                      }
                      Navigator.of(context).pop();
                      imgFromGalleryTruck();
                      update();
                    }),
                ListTile(
                  tileColor: Colors.white,
                  leading: const Icon(Icons.photo_camera),
                  title: const Text('Camera'),
                  onTap: () {
                    if (imageFileList?.length == 10) {
                      DioClient.get().toast("You can only add up to 10 images");
                      Navigator.of(context).pop();
                      return;
                    }
                    Navigator.of(context).pop();
                    imgFromCameraTruck();
                    update();
                  },
                ),
              ],
            ),
          );
        });
  }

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
          } else {
            if (isGalleryAccessDenied == true) {
              AppSettings.openAppSettings();
              print("isGalleryAccessDenied $isGalleryAccessDenied");
            }
            isGalleryAccessDenied = true;
          }
          update();
        }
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

  //SignUpApi
  bool isLoading = false;
  IndividualSignUpResponse individualSignUpResponse =
      IndividualSignUpResponse();
  individualSignUpApi() async {
    final request = IndividualSignUpRequest(
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        email: emailController.text,
        deviceToken: deviceToken,
        type: 2,
        country_code: selectedCountry.toString(),
        phone: phoneController.text,
        device_type: Platform.isAndroid ? "android" : "ios",
        password: passwordController.text,
        addTruck: AddTruck(
            pricePerMile: priceController.text,
            truckCapacity: weightController.text,
            truckHeight: heightController.text,
            truckLength: lengthController.text,
            truckNo: truckNumberController.text,
            truckType: typeController.text,
            truckWidth: widthController.text,
            driverDlNumber: dlNumberController.text,
            driverDlBackImage: uploadBackImageUrl,
            driverDlFrontImage: uploadFrontImageUrl,
            truckImages: truckImagesUrl));
    print("request---->>>${request.toJson()}");
    var response =
        await DioClient.get().dioPostMethod(ApiUrl.signUp, request.toJson());
    print("response---->>>${response.toString()}");
    individualSignUpResponse =
        IndividualSignUpResponse.fromJson(response!.data);
    if (individualSignUpResponse.code == 200) {
      log("response---->>>${individualSignUpResponse.code}");
      String token = individualSignUpResponse.body?.token ?? "";
      InitialTypeHelper.type = individualSignUpResponse.body?.user?.type;
      InitialTypeHelper.userId = individualSignUpResponse.body?.user?.id;
      Get.toNamed(Routes.SIGN_UP_VERIFICATION, arguments: emailController.text);
      print("type::::${InitialTypeHelper.type}");
      PreferenceManager.get().setAccessToken(token);
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(individualSignUpResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  //fileUpload

  String? uploadFrontImageUrl;
  String? uploadBackImageUrl;
  List<String> truckImagesUrl = [];
  UploadImageResponse uploadImageResponse = UploadImageResponse();

  Future<void> uploadtruckImage() async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"),
      );

      Map<String, String> headers = {
        "Authorization":
            "Bearer ${await PreferenceManager.get().getAccessToken()}",
        "Content-Type": "multipart/form-data"
      };

      if (imageFileList != null && imageFileList?.isNotEmpty == true) {
        print("imgfileList::::$imageFileList");
        for (XFile imageFile in imageFileList!) {
          final file = File(imageFile.path);
          request.files.add(
            http.MultipartFile(
              'image',
              file.readAsBytes().asStream(),
              file.lengthSync(),
              filename: file.path,
            ),
          );
        }
      }

      request.headers.addAll(headers);
      final response = await request.send();
      var responseData = await response.stream.toBytes();
      var responseString = String.fromCharCodes(responseData);
      uploadImageResponse =
          UploadImageResponse.fromJson(jsonDecode(responseString));
      if (uploadImageResponse.code == 200) {
        isImageApiHit = false;
        truckImagesUrl = uploadImageResponse.body ?? [];
        print("Response: ${uploadImageResponse.body}");
      } else {
        isImageApiHit = false;
      }

      update();
    } catch (e) {
      print('Error in uploadtruckImage: $e');
      // Handle the error as needed
    }
  }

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
