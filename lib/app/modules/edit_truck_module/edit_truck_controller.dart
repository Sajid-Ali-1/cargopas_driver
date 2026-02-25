import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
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
import '../../api_models/editTruck_model/EditTruckRequest.dart';
import '../../api_models/editTruck_model/EditTruckResponse.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../api_models/getTruckType_model/GetTruckTypeResponse.dart';
import '../../api_models/truckDetail_model/GetTruckDetailResponse.dart';
import '../../theme/app_colors.dart';

class EditTruckController extends GetxController {
  @override
  void onInit() {
    var truckDetails = Get.arguments;
    getTruckDetailResponse = truckDetails;
    truckNumberController.text = getTruckDetailResponse.body?.truckNo ?? "";
    typeController.text = getTruckDetailResponse.body?.truckType ?? "";
    lengthController.text = getTruckDetailResponse.body?.truckLength ?? "";
    widthController.text = getTruckDetailResponse.body?.truckWidth ?? "";
    heightController.text = getTruckDetailResponse.body?.truckHeight ?? "";
    weightController.text = getTruckDetailResponse.body?.truckCapacity ?? "";
    priceController.text =
        getTruckDetailResponse.body?.pricePerMile.toString() ?? "";
    getTruckDetailResponse.body?.truckImages?.forEach((element) {
      truckImagesUrl.add(element.truckImage.toString());
    });
    getMyTrucksApi();
    super.onInit();
  }

  TextEditingController truckNumberController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController lengthController = TextEditingController();
  TextEditingController widthController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  GetTruckDetailsResponse getTruckDetailResponse = GetTruckDetailsResponse();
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

  EditTruckResponse editTruckResponse = EditTruckResponse();
  editTruckApi() async {
    final request = EditTruckRequest(
        truckCapacity: weightController.text.isEmpty == true
            ? getTruckDetailResponse.body?.truckCapacity.toString() ?? ""
            : weightController.text,
        truckNo: truckNumberController.text.isEmpty == true
            ? getTruckDetailResponse.body?.truckNo.toString() ?? ""
            : truckNumberController.text,
        truckType: typeController.text.isEmpty == true
            ? getTruckDetailResponse.body?.truckType.toString() ?? ""
            : typeController.text,
        truckId: getTruckDetailResponse.body?.id.toString() ?? "",
        truckWidth: widthController.text.isEmpty == true
            ? getTruckDetailResponse.body?.truckWidth.toString() ?? ""
            : widthController.text,
        pricePerMile: priceController.text.isEmpty == true
            ? getTruckDetailResponse.body?.pricePerMile.toString() ?? ""
            : priceController.text,
        truckHeight: heightController.text.isEmpty == true
            ? getTruckDetailResponse.body?.truckHeight.toString() ?? ""
            : heightController.text,
        truckLength: lengthController.text.isEmpty == true
            ? getTruckDetailResponse.body?.truckLength.toString() ?? ""
            : lengthController.text,
        truckW9Document: w9DocumentImage == null
            ? getTruckDetailResponse.body?.truckW9Document
            : w9DocumentImageUrl,
        truckMcDot: mcDotImage == null
            ? getTruckDetailResponse.body?.truckMcDot
            : mcDotImageUrl,
        truckInsurance: insauranceDocumentImage == null
            ? getTruckDetailResponse.body?.truckInsurance
            : insauranceImageUrl,
        truckNoticeOfAssignment: noticeOfAssignmentImage == null
            ? getTruckDetailResponse.body?.truckNoticeOfAssignment
            : uploadNoticeImageUrl,
        truckImages: truckImagesUrl
        // truckImages: imageFileList?.isEmpty==true?getTruckDetailResponse.body?.truckImages:truckImagesUrl
        );
    print("request---->>>${request.toJson()}");
    var response =
        await DioClient.get().dioPostMethod(ApiUrl.editTruck, request.toJson());
    print("response---->>>${response.toString()}");
    editTruckResponse = EditTruckResponse.fromJson(response!.data);
    if (editTruckResponse.code == 200) {
      log("response---->>>${editTruckResponse.code}");
      Get.back();
      DioClient.get().toast("Changes Saved Successfully");
      isLoading = false;
      update();
    } else {
      DioClient.get().toast(editTruckResponse.message.toString());
      isLoading = false;
      update();
    }
  }

  bool isLoading = false;

  //imagePickr
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  //imagePickr
  File? mcDotImage;
  File? insauranceDocumentImage;
  File? w9DocumentImage;
  File? noticeOfAssignmentImage;
  bool isMcImageApiHit = false;
  bool isInsauranceImageApiHit = false;
  bool isw9ImageApiHit = false;
  bool isNoticeImageApiHit = false;
  bool isImageApiHit = false;
  File? frontImage;
  File? backImage;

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
        if (value.isGranted) {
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

  //truckimagesList
  final ImagePicker truckpicker = ImagePicker();
  List<XFile>? imageFileList = [];
  imgFromCameraTruck() async {
    try {
      imageFileList = [];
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
    imageFileList = [];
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
      await Permission.storage.request().then((value) async {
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
        print("selectedImagePath::::$noticeImagePath");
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
          print("selectedImagePath::::$noticeImagePath");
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
            print("selectedImagePath::::$noticeImagePath");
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
        print("selectedImagePath::::$noticeImagePath");
        isImageApiHit = true;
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
          print("selectedImagePath::::$noticeImagePath");
          isImageApiHit = true;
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
            print("selectedImagePath::::$noticeImagePath");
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
      uploadImageResponse.body = [];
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
        print("Response: ${uploadImageResponse.body}");
        uploadImageResponse.body?.forEach((element) {
          truckImagesUrl.add(element.toString());
        });
      } else {
        isImageApiHit = false;
      }

      update();
    } catch (e) {
      print('Error in uploadtruckImage: $e');
      // Handle the error as needed
    }
  }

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
}
