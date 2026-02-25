import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:cargopas_driver_v1/app/api_models/addDocumets_model/AddDocumentsRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/addDocumets_model/AddocumentsResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/individualProfile_model/IndividualProfileResponse.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/editTruck_model/EditTruckRequest.dart';
import '../../api_models/editTruck_model/EditTruckResponse.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';

class AddDocumentsScreenController extends GetxController {
  @override
  void onInit() {
    individualProfileResponse = Get.arguments;
    selectedImagePath =
        individualProfileResponse.body?.vehicleInformation?.truckMcDot;
    selectedInsauranceImagePath =
        individualProfileResponse.body?.vehicleInformation?.truckInsurance;
    w9DocumentImagePath =
        individualProfileResponse.body?.vehicleInformation?.truckW9Document;
    noticeImagePath = individualProfileResponse
        .body?.vehicleInformation?.truckNoticeOfAssignment;
    update();
    super.onInit();
  }

  EditTruckResponse editTruckResponse = EditTruckResponse();
  editTruckApi() async {
    isLoading = true;
    update();
    List<String> truckImages = [];
    individualProfileResponse.body?.vehicleInformation?.truckImages
        ?.forEach((element) {
      truckImages.add(element.truckImage.toString());
    });
    final request = EditTruckRequest(
      truckCapacity: individualProfileResponse
              .body?.vehicleInformation?.truckCapacity
              .toString() ??
          "",
      truckNo: individualProfileResponse.body?.vehicleInformation?.truckNo
              .toString() ??
          "",
      truckType: individualProfileResponse.body?.vehicleInformation?.truckType
              .toString() ??
          "",
      truckId:
          individualProfileResponse.body?.vehicleInformation?.id.toString() ??
              "",
      truckWidth: individualProfileResponse.body?.vehicleInformation?.truckWidth
              .toString() ??
          "",
      pricePerMile: individualProfileResponse
              .body?.vehicleInformation?.pricePerMile
              .toString() ??
          "",
      truckHeight: individualProfileResponse
              .body?.vehicleInformation?.truckHeight
              .toString() ??
          "",
      truckLength: individualProfileResponse
              .body?.vehicleInformation?.truckLength
              .toString() ??
          "",
      truckImages: truckImages,
      truckW9Document: w9DocumentImageUrl ??
          individualProfileResponse.body?.vehicleInformation?.truckW9Document,
      truckMcDot: mcDotImageUrl ??
          individualProfileResponse.body?.vehicleInformation?.truckMcDot,
      truckInsurance: insauranceImageUrl ??
          individualProfileResponse.body?.vehicleInformation?.truckInsurance,
      truckNoticeOfAssignment: uploadNoticeImageUrl ??
          individualProfileResponse
              .body?.vehicleInformation?.truckNoticeOfAssignment,
    );
    print("request---->>>${request.toJson()}");
    var response =
        await DioClient.get().dioPostMethod(ApiUrl.editTruck, request.toJson());
    print("response---->>>${response.toString()}");
    editTruckResponse = EditTruckResponse.fromJson(response!.data);
    if (editTruckResponse.code == 200) {
      log("response---->>>${editTruckResponse.code}");
      isLoading = false;
      DioClient.get().toast("Documents edited successfully");
      Get.back();
      update();
    } else {
      DioClient.get().toast(editTruckResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  IndividualProfileResponse individualProfileResponse =
      IndividualProfileResponse();
  File? mcDotImage;
  File? insauranceDocumentImage;
  File? w9DocumentImage;
  File? noticeOfAssignmentImage;
  bool isMcImageApiHit = false;
  bool isInsauranceImageApiHit = false;
  bool isw9ImageApiHit = false;
  bool isNoticeImageApiHit = false;
  bool isImageApiHit = false;
  bool isBackImageApiHit = false;
  File? frontImage;
  File? backImage;

  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;

  //mcDotImage
  final ImagePicker _picker = ImagePicker();
  String? selectedImagePath;
  imgFromCamera() async {
    try {
      final pickedImage = await _picker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
            pickedImage.path.toLowerCase().endsWith('.jpeg')) {
          mcDotImage = File(pickedImage.path);
          print("selectedImagePath::::${pickedImage.path}");
          List<String> pathComponents = pickedImage.path.split('/');
          String fileNameWithExtension = pathComponents.last;
          selectedImagePath = fileNameWithExtension.split('.').first;
          print("selectedImagePath::::$selectedImagePath");
          isMcImageApiHit = true;
          uploadMcDotImage();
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
            mcDotImage = File(pickedImage.path);
            // Extract the word before the file extension
            List<String> pathComponents = pickedImage.path.split('/');
            String fileNameWithExtension = pathComponents.last;
            selectedImagePath = fileNameWithExtension.split('.').first;
            isMcImageApiHit = true;
            uploadMcDotImage();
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
        final pickedImage =
            await _picker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
              pickedImage.path.toLowerCase().endsWith('.jpeg')) {
            mcDotImage = File(pickedImage.path);
            // Extract the word before the file extension
            List<String> pathComponents = pickedImage.path.split('/');
            String fileNameWithExtension = pathComponents.last;
            selectedImagePath = fileNameWithExtension.split('.').first;
            isMcImageApiHit = true;
            uploadMcDotImage();
            update();
            print("selectedImagePath::::$selectedImagePath");
          } else {
            DioClient.get().toast("Please select a jpg or jpeg file ");
            // Show an error message or handle the case when the selected file is not jpg/jpeg
            print("Invalid file format. Please select a jpg or jpeg file.");
          }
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

  //insaurenceImage
  final ImagePicker insaurencePicker = ImagePicker();
  String? selectedInsauranceImagePath;
  insauranceImageFromCamera() async {
    try {
      final pickedImage =
          await insaurencePicker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
            pickedImage.path.toLowerCase().endsWith('.jpeg')) {
          insauranceDocumentImage = File(pickedImage.path);
          print("selectedImagePath::::${pickedImage.path}");
          List<String> pathComponents = pickedImage.path.split('/');
          String fileNameWithExtension = pathComponents.last;
          selectedInsauranceImagePath = fileNameWithExtension.split('.').first;
          print("selectedImagePath::::$selectedInsauranceImagePath");
          isInsauranceImageApiHit = true;
          uploadInsauranceImage();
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

  insauranceImageFromGallery() async {
    if (Platform.isIOS) {
      try {
        final pickedImage =
            await insaurencePicker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
              pickedImage.path.toLowerCase().endsWith('.jpeg')) {
            insauranceDocumentImage = File(pickedImage.path);
            // Extract the word before the file extension
            List<String> pathComponents = pickedImage.path.split('/');
            String fileNameWithExtension = pathComponents.last;
            selectedInsauranceImagePath =
                fileNameWithExtension.split('.').first;
            isInsauranceImageApiHit = true;
            uploadInsauranceImage();
            update();
            print("selectedImagePath::::$selectedInsauranceImagePath");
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
              insauranceDocumentImage = File(pickedImage.path);
              // Extract the word before the file extension
              List<String> pathComponents = pickedImage.path.split('/');
              String fileNameWithExtension = pathComponents.last;
              selectedInsauranceImagePath =
                  fileNameWithExtension.split('.').first;
              isInsauranceImageApiHit = true;
              uploadInsauranceImage();
              update();
              print("selectedImagePath::::$selectedInsauranceImagePath");
            } else {
              DioClient.get().toast("Please select a jpg or jpeg file ");
              // Show an error message or handle the case when the selected file is not jpg/jpeg
              print("Invalid file format. Please select a jpg or jpeg file.");
            }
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

  void showInsaurencePicker(context) {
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
                    insauranceImageFromGallery();
                    Navigator.of(context).pop();
                  }),
              ListTile(
                tileColor: whiteColor,
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  insauranceImageFromCamera();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

  //w9DocumentImage
  final ImagePicker w9DocumentPicker = ImagePicker();
  String? w9DocumentImagePath;
  w9DocumentFromCamera() async {
    try {
      final pickedImage =
          await w9DocumentPicker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
            pickedImage.path.toLowerCase().endsWith('.jpeg')) {
          w9DocumentImage = File(pickedImage.path);
          print("selectedImagePath::::${pickedImage.path}");
          List<String> pathComponents = pickedImage.path.split('/');
          String fileNameWithExtension = pathComponents.last;
          w9DocumentImagePath = fileNameWithExtension.split('.').first;
          print("selectedImagePath::::$w9DocumentImagePath");
          isw9ImageApiHit = true;
          uploadW9DocumentImage();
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

  w9DocumentFromGallery() async {
    if (Platform.isIOS) {
      try {
        final pickedImage =
            await w9DocumentPicker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
              pickedImage.path.toLowerCase().endsWith('.jpeg')) {
            w9DocumentImage = File(pickedImage.path);
            // Extract the word before the file extension
            List<String> pathComponents = pickedImage.path.split('/');
            String fileNameWithExtension = pathComponents.last;
            w9DocumentImagePath = fileNameWithExtension.split('.').first;
            isw9ImageApiHit = true;
            uploadW9DocumentImage();
            update();
            print("selectedImagePath::::$w9DocumentImagePath");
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
              await w9DocumentPicker.pickImage(source: ImageSource.gallery);
          if (pickedImage != null) {
            if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
                pickedImage.path.toLowerCase().endsWith('.jpeg')) {
              w9DocumentImage = File(pickedImage.path);
              // Extract the word before the file extension
              List<String> pathComponents = pickedImage.path.split('/');
              String fileNameWithExtension = pathComponents.last;
              w9DocumentImagePath = fileNameWithExtension.split('.').first;
              isw9ImageApiHit = true;
              uploadW9DocumentImage();
              update();
              print("selectedImagePath::::$w9DocumentImagePath");
            } else {
              DioClient.get().toast("Please select a jpg or jpeg file ");
              // Show an error message or handle the case when the selected file is not jpg/jpeg
              print("Invalid file format. Please select a jpg or jpeg file.");
            }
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

  void w9DocumentSelectionPicker(context) {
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
                    w9DocumentFromGallery();
                    Navigator.of(context).pop();
                  }),
              ListTile(
                tileColor: whiteColor,
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  w9DocumentFromCamera();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

  //noticeofAssignment
  final ImagePicker noticePicker = ImagePicker();
  String? noticeImagePath;
  noticeFromCamera() async {
    try {
      final pickedImage =
          await noticePicker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
            pickedImage.path.toLowerCase().endsWith('.jpeg')) {
          noticeOfAssignmentImage = File(pickedImage.path);
          print("selectedImagePath::::${pickedImage.path}");
          List<String> pathComponents = pickedImage.path.split('/');
          String fileNameWithExtension = pathComponents.last;
          noticeImagePath = fileNameWithExtension.split('.').first;
          print("selectedImagePath::::$noticeImagePath");
          isNoticeImageApiHit = true;
          uploadNoticeImage();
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

  noticeFromGallery() async {
    if (Platform.isIOS) {
      try {
        final pickedImage =
            await noticePicker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
              pickedImage.path.toLowerCase().endsWith('.jpeg')) {
            noticeOfAssignmentImage = File(pickedImage.path);
            // Extract the word before the file extension
            List<String> pathComponents = pickedImage.path.split('/');
            String fileNameWithExtension = pathComponents.last;
            noticeImagePath = fileNameWithExtension.split('.').first;
            isNoticeImageApiHit = true;
            uploadNoticeImage();
            update();
            print("selectedImagePath::::$noticeImagePath");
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
              await noticePicker.pickImage(source: ImageSource.gallery);
          if (pickedImage != null) {
            if (pickedImage.path.toLowerCase().endsWith('.jpg') ||
                pickedImage.path.toLowerCase().endsWith('.jpeg')) {
              noticeOfAssignmentImage = File(pickedImage.path);
              // Extract the word before the file extension
              List<String> pathComponents = pickedImage.path.split('/');
              String fileNameWithExtension = pathComponents.last;
              noticeImagePath = fileNameWithExtension.split('.').first;
              isNoticeImageApiHit = true;
              uploadNoticeImage();
              update();
              print("selectedImagePath::::$noticeImagePath");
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

  void noticeSelectionPicker(context) {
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
                    noticeFromGallery();
                    Navigator.of(context).pop();
                  }),
              ListTile(
                tileColor: whiteColor,
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  noticeFromCamera();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

  String? mcDotImageUrl;
  String? insauranceImageUrl;
  String? w9DocumentImageUrl;
  String? uploadNoticeImageUrl;

  UploadImageResponse uploadImageResponse = UploadImageResponse();

  Future<void> uploadMcDotImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };

    if (mcDotImage != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          mcDotImage!.readAsBytes().asStream(),
          mcDotImage!.lengthSync(),
          filename: mcDotImage!.path,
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
      isMcImageApiHit = false;
      mcDotImageUrl = uploadImageResponse.body?[0] ?? "";
      // if(mcDotImage!=null &&insauranceImageUrl!=null&&w9DocumentImage!=null&& noticeOfAssignmentImage==null ){
      //   print("apihit");
      // }
      // else if(mcDotImage!=null &&insauranceImageUrl!=null&&w9DocumentImage!=null&& noticeOfAssignmentImage!=null ){
      //   print("apihitwithoption");
      // }
      print("response:::${uploadImageResponse.body}");
    } else {
      isMcImageApiHit = false;
    }
    update();
  }

  Future<void> uploadInsauranceImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };
    if (insauranceDocumentImage != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          insauranceDocumentImage!.readAsBytes().asStream(),
          insauranceDocumentImage!.lengthSync(),
          filename: insauranceDocumentImage!.path,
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
      isInsauranceImageApiHit = false;
      insauranceImageUrl = uploadImageResponse.body?[0] ?? "";
      // changeProfileApi();
      print("response:::${uploadImageResponse.body}");
    } else {
      isInsauranceImageApiHit = false;
    }
    update();
  }

  Future<void> uploadW9DocumentImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };

    if (w9DocumentImage != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          w9DocumentImage!.readAsBytes().asStream(),
          w9DocumentImage!.lengthSync(),
          filename: w9DocumentImage!.path,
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
      isw9ImageApiHit = false;
      w9DocumentImageUrl = uploadImageResponse.body?[0] ?? "";
      // changeProfileApi();
      print("response:::${uploadImageResponse.body}");
    } else {
      isw9ImageApiHit = false;
    }
    update();
  }

  Future<void> uploadNoticeImage() async {
    var request = http.MultipartRequest(
        "POST", Uri.parse("http://45.33.118.219:4371/api/v1/auth/file-upload"));
    Map<String, String> headers = {
      "Authorization":
          "Bearer ${await PreferenceManager.get().getAccessToken()}",
      "Content-Type": "multipart/form-data"
    };

    if (noticeOfAssignmentImage != null) {
      request.files.add(
        http.MultipartFile(
          "image",
          noticeOfAssignmentImage!.readAsBytes().asStream(),
          noticeOfAssignmentImage!.lengthSync(),
          filename: noticeOfAssignmentImage!.path,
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
      isNoticeImageApiHit = false;
      uploadNoticeImageUrl = uploadImageResponse.body?[0] ?? "";
      // changeProfileApi();
      print("response:::${uploadImageResponse.body}");
    } else {
      isNoticeImageApiHit = false;
    }
    update();
  }

  //SignUpApi
  bool isLoading = false;
  AddDocumentsResponse addDocumentsResponse = AddDocumentsResponse();
  addDocumentsApi() async {
    isLoading = true;
    update();
    final request = AddDocumentsRequest(
      truckInsurance: insauranceImageUrl,
      truckMcDot: mcDotImageUrl,
      truckNoticeOfAssignment: uploadNoticeImageUrl,
      truckW9Document: w9DocumentImageUrl,
    );
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.addTruckDocuments, request.toJson());
    print("response---->>>${response.toString()}");
    addDocumentsResponse = AddDocumentsResponse.fromJson(response!.data);
    if (addDocumentsResponse.code == 200) {
      log("response---->>>${addDocumentsResponse.code}");
      DioClient.get().toast("Documents added successfully");
      Get.offAllNamed(Routes.HOME_SCREEN, arguments: true);
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(addDocumentsResponse.message.toString());
      isLoading = false;
      update();
    }
  }
}
