import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:cargopas_driver_v1/app/api_models/editDriver_model/EditDriverRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/editDriver_model/EditDriverResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/editProfile_model/EditUserProfileRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/editProfile_model/EditUserProfileResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/editTruck_model/EditTruckRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/editTruck_model/EditTruckResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/individualProfile_model/IndividualProfileResponse.dart';
import 'package:cargopas_driver_v1/app/helper_widgets/initialHelper.dart';
import 'package:country_list_pick/country_list_pick.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/companyProfile_model/CompanyProfileResponse.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../api_models/getTruckType_model/GetTruckTypeResponse.dart';
import '../../theme/app_colors.dart';

class CompanyEditProfileController extends GetxController {
  @override
  void onInit() {
    getMyDetailsApi();
    getMyTrucksApi();
    super.onInit();
  }

  TextEditingController companyNameController = TextEditingController();
  TextEditingController registerLicenseController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController truckNumberController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController lengthController = TextEditingController();
  TextEditingController widthController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController dlNumberController = TextEditingController();
  String selectedCountryCode = '';
  CountryCode selectedCountry = CountryCode(dialCode: "+234");

  void onCountryChange(CountryCode? countryCode) {
    selectedCountry = countryCode!;
    print("code${countryCode.dialCode}");
    print("code${countryCode.code}");
    update();
  }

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

//getDetailApi
  CompanyProfileResponse companyProfileResponse = CompanyProfileResponse();
  IndividualProfileResponse individualProfileResponse =
      IndividualProfileResponse();
  bool isSave = false;
  bool isVehicleSave = false;
  bool isDriverSave = false;
  Future<void> getMyDetailsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.userProfile);
    companyProfileResponse = CompanyProfileResponse.fromJson(response!.data);
    individualProfileResponse =
        IndividualProfileResponse.fromJson(response.data);
    log("getCompany::::${companyProfileResponse.toJson()}");
    if (companyProfileResponse.code == 200) {
      companyNameController.text =
          companyProfileResponse.body?.companyName ?? "";
      emailController.text = companyProfileResponse.body?.email ?? "";
      phoneController.text = companyProfileResponse.body?.phone ?? "";
      selectedCountryCode = companyProfileResponse.body?.country_code ?? "";
      registerLicenseController.text =
          companyProfileResponse.body?.company_register_license ?? "";
      selectedImagePath = companyProfileResponse.body?.business_registration ??
          "Business Registration Document";

      print("SUCCESS::::::::$selectedCountryCode");
    }
    if (individualProfileResponse.code == 200) {
      emailController.text = individualProfileResponse.body?.email ?? "";
      phoneController.text = individualProfileResponse.body?.phone ?? "";
      firstNameController.text =
          individualProfileResponse.body?.firstName ?? "";
      lastNameController.text = individualProfileResponse.body?.lastName ?? "";
      truckNumberController.text =
          individualProfileResponse.body?.vehicleInformation?.truckNo ?? "";
      typeController.text =
          individualProfileResponse.body?.vehicleInformation?.truckType ?? "";
      lengthController.text =
          individualProfileResponse.body?.vehicleInformation?.truckLength ?? "";
      widthController.text =
          individualProfileResponse.body?.vehicleInformation?.truckWidth ?? "";
      heightController.text =
          individualProfileResponse.body?.vehicleInformation?.truckHeight ?? "";
      weightController.text =
          individualProfileResponse.body?.vehicleInformation?.truckCapacity ??
              "";
      priceController.text = individualProfileResponse
              .body?.vehicleInformation?.pricePerMile
              .toString() ??
          "";
      dlNumberController.text =
          individualProfileResponse.body?.driverDetails?.driverDlNumber ?? "";
      individualProfileResponse.body?.vehicleInformation?.truckImages
          ?.forEach((element) {
        truckImagesUrl.add(element.truckImage.toString());
      });
    }
    update();
  }

  EditUserProfileResponse editUserProfileResponse = EditUserProfileResponse();
  editProfileApi() async {
    final request = EditUserProfileRequest(
      profile: InitialTypeHelper.type == 1
          ? companyProfileResponse.body?.profile
          : InitialTypeHelper.type == 2
              ? individualProfileResponse.body?.profile
              : "",
      phone: phoneController.text.isEmpty == true
          ? InitialTypeHelper.type == 1
              ? companyProfileResponse.body?.phone ?? phoneController.text
              : InitialTypeHelper.type == 2
                  ? individualProfileResponse.body?.phone ??
                      phoneController.text
                  : ""
          : phoneController.text,
      country_code: selectedCountryCode.isEmpty == true
          ? InitialTypeHelper.type == 1
              ? companyProfileResponse.body?.country_code ??
                  selectedCountry.toString()
              : InitialTypeHelper.type == 2
                  ? individualProfileResponse.body?.country_code ??
                      selectedCountry.toString()
                  : ""
          : selectedCountry.toString(),
      email: emailController.text.isEmpty == true
          ? InitialTypeHelper.type == 1
              ? companyProfileResponse.body?.email ?? emailController.text
              : InitialTypeHelper.type == 2
                  ? individualProfileResponse.body?.email ??
                      emailController.text
                  : ""
          : emailController.text,
      lastName: lastNameController.text.isEmpty == true
          ? individualProfileResponse.body?.lastName
          : lastNameController.text,
      firstName: firstNameController.text.isEmpty == true
          ? individualProfileResponse.body?.firstName
          : firstNameController.text,
      companyName: companyNameController.text.isEmpty == true
          ? companyProfileResponse.body?.companyName
          : companyNameController.text,
      companyRegisterLicense: registerLicenseController.text.isEmpty == true
          ? companyProfileResponse.body?.company_register_license
          : registerLicenseController.text,
      business_registration: businessRegistrationImageUrl ??
          companyProfileResponse.body?.business_registration,
    );
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.editUserProfile, request.toJson());
    print("response---->>>${response.toString()}");
    editUserProfileResponse = EditUserProfileResponse.fromJson(response!.data);
    if (editUserProfileResponse.code == 200) {
      log("response---->>>${editUserProfileResponse.code}");
      if (InitialTypeHelper.type == 1) {
        DioClient.get().toast("Changes saved successfully");
        Get.back();
      } else if (InitialTypeHelper.type == 2 &&
          currentStep == 0 &&
          isSave == false) {
        currentStep = currentStep + 1;
        update();
      } else if (InitialTypeHelper.type == 2 &&
          currentStep == 0 &&
          isSave == true) {
        Get.back();
        DioClient.get().toast("Changes saved successfully");
      } else {
        print("Api hit success");
      }
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(editUserProfileResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  EditTruckResponse editTruckResponse = EditTruckResponse();
  editTruckApi() async {
    final request = EditTruckRequest(
      truckCapacity: weightController.text.isEmpty == true
          ? individualProfileResponse.body?.vehicleInformation?.truckCapacity
                  .toString() ??
              ""
          : weightController.text,
      truckNo: truckNumberController.text.isEmpty == true
          ? individualProfileResponse.body?.vehicleInformation?.truckNo
                  .toString() ??
              ""
          : truckNumberController.text,
      truckType: typeController.text.isEmpty == true
          ? individualProfileResponse.body?.vehicleInformation?.truckType
                  .toString() ??
              ""
          : typeController.text,
      truckId:
          individualProfileResponse.body?.vehicleInformation?.id.toString() ??
              "",
      truckWidth: widthController.text.isEmpty == true
          ? individualProfileResponse.body?.vehicleInformation?.truckWidth
                  .toString() ??
              ""
          : widthController.text,
      pricePerMile: priceController.text.isEmpty == true
          ? individualProfileResponse.body?.vehicleInformation?.pricePerMile
                  .toString() ??
              ""
          : priceController.text,
      truckHeight: heightController.text.isEmpty == true
          ? individualProfileResponse.body?.vehicleInformation?.truckHeight
                  .toString() ??
              ""
          : heightController.text,
      truckLength: lengthController.text.isEmpty == true
          ? individualProfileResponse.body?.vehicleInformation?.truckLength
                  .toString() ??
              ""
          : lengthController.text,
      truckImages: truckImagesUrl,
      truckW9Document:
          individualProfileResponse.body?.vehicleInformation?.truckW9Document,
      truckMcDot:
          individualProfileResponse.body?.vehicleInformation?.truckMcDot,
      truckInsurance:
          individualProfileResponse.body?.vehicleInformation?.truckInsurance,
      truckNoticeOfAssignment: individualProfileResponse
          .body?.vehicleInformation?.truckNoticeOfAssignment,
    );
    print("request---->>>${request.toJson()}");
    var response =
        await DioClient.get().dioPostMethod(ApiUrl.editTruck, request.toJson());
    print("response---->>>${response.toString()}");
    editTruckResponse = EditTruckResponse.fromJson(response!.data);
    if (editTruckResponse.code == 200) {
      log("response---->>>${editTruckResponse.code}");

      if (InitialTypeHelper.type == 2 &&
          currentStep == 1 &&
          isVehicleSave == false) {
        currentStep = currentStep + 1;
        update();
      } else if (InitialTypeHelper.type == 2 &&
          currentStep == 1 &&
          isVehicleSave == true) {
        Get.back();
        DioClient.get().toast("Changes saved successfully");
      } else {
        print("Api hit success");
      }
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(editUserProfileResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  EditDriverResponse editDriverResponse = EditDriverResponse();
  editDriverApi() async {
    final request = EditDriverRequest(
      driverId:
          individualProfileResponse.body?.driverDetails?.id.toString() ?? "",
      driverDlNumber: dlNumberController.text.isEmpty == true
          ? individualProfileResponse.body?.driverDetails?.driverDlNumber
          : dlNumberController.text,
      driverDlBackImage: backImage == null
          ? individualProfileResponse.body?.driverDetails?.driverDlBackImage
          : uploadBackImageUrl,
      driverDlFrontImage: frontImage == null
          ? individualProfileResponse.body?.driverDetails?.driverDlFrontImage
          : uploadFrontImageUrl,
    );
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.editDriver, request.toJson());
    print("response---->>>${response.toString()}");
    editDriverResponse = EditDriverResponse.fromJson(response!.data);
    if (editDriverResponse.code == 200) {
      log("response---->>>${editDriverResponse.code}");

      if (InitialTypeHelper.type == 2 &&
          currentStep == 2 &&
          isDriverSave == false) {
        print("button");
        Get.back();
        DioClient.get().toast("Changes saved successfully");
        update();
      } else if (InitialTypeHelper.type == 2 &&
          currentStep == 2 &&
          isDriverSave == true) {
        print("button check::::");
        Get.back();
        DioClient.get().toast("Changes saved successfully");
      } else {
        print("Api hit success");
      }
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(editDriverResponse.message.toString());
      isLoading = false;
      update();
    }
  }
//Individual Edit Profile

  int currentStep = 0;
  List<Step> steps = [
    const Step(title: Text(''), content: Text('')),
    const Step(title: Text(''), content: Text('')),
    const Step(title: Text(''), content: Text('')),
  ];

  //imagePickr
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  //imagePickr

  bool isImageApiHit = false;
  File? frontImage;
  File? backImage;

  //truckimagesList
  final ImagePicker truckPicker = ImagePicker();
  List<XFile>? imageFileList = [];
  imgFromCameraTruck() async {
    try {
      imageFileList = [];
      final XFile? pickedImage = await truckPicker.pickImage(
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
          AppSettings.openAppSettings();
          print("isCameraAccessDenied $isCameraAccessDenied");
        }
        isCameraAccessDenied = true;
        update();
      }
    }
  }

  imgFromGalleryTruck() async {
    imageFileList = [];
    if (Platform.isIOS) {
      try {
        final List<XFile> selectedImages = await truckPicker.pickMultiImage();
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
          AppSettings.openAppSettings();
          print("isGalleryAccessDenied $isGalleryAccessDenied");
        }
        isGalleryAccessDenied = true;
        update();
      }
    } else {
      await Permission.storage.request().then((value) async {
        if (value.isGranted) {
          final List<XFile> selectedImages = await truckPicker.pickMultiImage();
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
            AppSettings.openAppSettings();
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
        AppSettings.openAppSettings();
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
          AppSettings.openAppSettings();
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
        isImageApiHit = true;
        uploadBackImage();
        update();
      }
    } catch (e) {
      print("exc::${e.toString()}");
      if (isCameraAccessDenied == true) {
        AppSettings.openAppSettings();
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
          isImageApiHit = true;
          uploadBackImage();
          update();
        }
      } catch (e) {
        print("exc::${e.toString()}");
        if (isGalleryAccessDenied == true) {
          AppSettings.openAppSettings();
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
            isImageApiHit = true;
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

  bool isLoading = false;

  //fileUpload
  String? mcDotImageUrl;
  String? insauranceImageUrl;
  String? w9DocumentImageUrl;
  String? uploadNoticeImageUrl;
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
        uploadImageResponse.body?.forEach((element) {
          truckImagesUrl.add(element.toString());
        });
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
      isImageApiHit = false;
      uploadBackImageUrl = uploadImageResponse.body?[0] ?? "";
      print("response:::${uploadImageResponse.body}");
    } else {
      isImageApiHit = false;
    }
    update();
  }

  final ImagePicker _picker = ImagePicker();
  String? selectedImagePath;
  File? businessRegistrationImage;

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
