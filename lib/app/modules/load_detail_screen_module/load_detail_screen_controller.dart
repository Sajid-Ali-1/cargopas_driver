import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:cargopas_driver_v1/app/api_models/GetLoadDetail_model/GetLoadDetailResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/cancelLoad_model/CancelLoadRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/cancelLoad_model/CancelLoadResponse.dart';
import 'package:cargopas_driver_v1/app/api_models/loadProgress_model/LoadProgressRequest.dart';
import 'package:cargopas_driver_v1/app/api_models/otpVerify_model/OtpVerificationResponse.dart';
import 'package:cargopas_driver_v1/app/confirmDelivery/confirm_delivery_request.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sizer/sizer.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/assignDriver_model/AssignDriverRequest.dart';
import '../../api_models/assignDriver_model/AssignDriverResponse.dart';
import '../../api_models/createRoom/create_room_response.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../api_models/getUnassignedDrivers_model/GetUnassignedDriver.dart';
import '../../api_models/loadProgress_model/LoadProgressResponse.dart';
import '../../api_models/sendMessage/send_message_request.dart';
import '../../api_models/waybill_model/waybill_response_model.dart';
import '../../helper_widgets/hex_color.dart';
import '../../helper_widgets/submit_button_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../routes/app_pages.dart';
import '../../theme/app_colors.dart';

class LoadDetailScreenController extends GetxController {
  var loadId = Get.arguments;
  String otpNumber = "";

  @override
  void onInit() {
    loadDetailApi();
    getUnassignedDriversApi();
    print("loadId$loadId");
    super.onInit();
  }

  //getMyTruckApi
  LoadDetailResponse loadDetailResponse = LoadDetailResponse();

  Future<void> loadDetailApi() async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.getLoadDetails}?load_id=$loadId");
    log("loadDetailRes::::${response.toString()}");
    loadDetailResponse = LoadDetailResponse.fromJson(response!.data);
    log("loadDetailResponse::::${loadDetailResponse.body?.status}");
    if (loadDetailResponse.code == 200) {
      // getBookingStatusApi(loadDetailResponse.body?.status??0);
      print("SUCCESS");
      isLoading = false;
    }
    update();
  }

  bool isLoading = false;
  LoadProgressResponse loadProgressResponse = LoadProgressResponse();
  CreateRoomResponse createRoomResponse = CreateRoomResponse();

  updateLoadProgressApi() async {
    if (loadDetailResponse.body?.status != '9') {
      isLoading = true;
      update();
      final request = LoadProgressRequest(
          type: loadDetailResponse.body?.status == "2"
              ? "4"
              : "${int.parse(loadDetailResponse.body?.status ?? "") + 1}",
          load_id: loadDetailResponse.body?.id.toString());
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.updateProgressOfLoad, request.toJson());
      print("response---->>>${response.toString()}");
      loadProgressResponse = LoadProgressResponse.fromJson(response!.data);
      if (loadProgressResponse.code == 200) {
        log("response---->>>${loadProgressResponse.code}");
        update();
      } else {
        DioClient.get().toast(loadProgressResponse.message.toString());
        isLoading = false;
        update();
      }
    }
  }

  Future<dynamic> createChatRoom(String userId) async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.createChatRoom}?receiver_id=$userId");
    print("res--->${response.toString()}");
    createRoomResponse = CreateRoomResponse.fromJson(response!.data);
    if (createRoomResponse.code == 200) {
      print("res--->${createRoomResponse.toJson()}");
    }
    update();
    return response;
  }

  CancelLoadResponse cancelLoadResponse = CancelLoadResponse();
  OtpVerificationResponse otpVerificationResponse = OtpVerificationResponse();

  cancelLoadApi() async {
    try {
      final request = CancelLoadRequest(loadId: loadId);
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.cancelLoad, request.toJson());
      print("response---->>>${response.toString()}");
      cancelLoadResponse = CancelLoadResponse.fromJson(response!.data);
      if (cancelLoadResponse.code == 200) {
        DioClient.get().toast("Load cancelled successfully");
        Get.back();
        Get.back();
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(cancelLoadResponse.message.toString());
        isLoading = false;
        update();
      }
    } catch (e) {
      Timer(const Duration(seconds: 1), () {
        isLoading = false;
        update();
      });
      //DioClient.get().toAst(loginResponse.message.toString());
    }
  }

  RxBool isConfirmLoading = false.obs;

  confirmDelivery(String otp) async {
    isConfirmLoading.value = true;
    update();
    final request = LoadConfirmationRequest(loadId: loadId, code: otp);
    print("request---->>>${request.toJson()}");
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.confirmDelivery, request.toJson());
    await updateLoadProgressApi();
    print("response---->>>${response.toString()}");
    otpVerificationResponse = OtpVerificationResponse.fromJson(response!.data);
    if (otpVerificationResponse.code == 200) {
      isConfirmLoading.value = false;
      Get.back(closeOverlays: true);
      loadImageBottomSheet(Get.context);
      update();
    } else {
      DioClient.get().toast(otpVerificationResponse.message.toString());
      isConfirmLoading.value = false;
      update();
    }
  }

  void confirmationDialog(context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.8),
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Material(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(1.h),
            ),
            color: Colors.white,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(2.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextWidget(
                    text: "Delivered Successfully",
                    size: 12.sp,
                    bold: FontWeight.w400,
                    color: Colors.black,
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  SvgPicture.asset('assets/images/delivered_successfully.svg'),
                  SizedBox(
                    height: 4.8.h,
                  ),
                  TextWidget(
                    text: "Your Load Delivered Successfully",
                    size: 11.sp,
                    bold: FontWeight.w500,
                    color: Colors.black,
                  ),
                  SizedBox(
                    height: 4.h,
                  ),
                  SubmitButtonHelper(
                    text: "Go To Home",
                    onTap: () {
                      Navigator.of(context).pop();
                      Get.offAllNamed(Routes.HOME_SCREEN, arguments: 0);
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  GetUnassignedDrivers getUnassignedDrivers = GetUnassignedDrivers();
  Future<void> getUnassignedDriversApi() async {
    var response =
        await DioClient.get().dioGetMethod(ApiUrl.getUnassignedDriver);
    getUnassignedDrivers = GetUnassignedDrivers.fromJson(response!.data);
    log("getMyTruckResponse::::${getUnassignedDrivers.toJson()}");
    if (getUnassignedDrivers.code == 200) {
      print("SUCCESS");
    }
    update();
  }

  AssignDriverResponse assignDriverResponse = AssignDriverResponse();
  assignDriverApi(int index, int driverId, int truckId) async {
    try {
      final request = AssignDriverRequest(
        driverId: driverId.toString(),
        truckId: truckId.toString(),
      );
      print("request---->>>${request.toJson()}");
      var response = await DioClient.get()
          .dioPostMethod(ApiUrl.assignDriver, request.toJson());
      print("response---->>>${response.toString()}");
      assignDriverResponse = AssignDriverResponse.fromJson(response!.data);
      if (assignDriverResponse.code == 200) {
        log("response---->>>${assignDriverResponse.code}");
        DioClient.get().toast("Driver assigned successfully");
        Get.back();
        isLoading = false;
        update();
      } else {
        DioClient.get().toast(assignDriverResponse.message.toString());
        isLoading = false;
        update();
      }
    } catch (e) {
      Timer(const Duration(seconds: 1), () {
        isLoading = false;
        update();
      });
      //DioClient.get().toAst(loginResponse.message.toString());
    }
  }

  File? image;
  final ImagePicker _picker = ImagePicker();
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  String imageUrl = "";
  UploadImageResponse uploadImageResponse = UploadImageResponse();

  imgFromCamera(Function(void Function()) setState) async {
    try {
      final pickedImage = await _picker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        image = File(pickedImage.path);
        uploadProfileImage();
        setState(() {});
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

  imgFromGallery(Function(void Function()) setState) async {
    if (Platform.isIOS) {
      try {
        final pickedImage =
            await _picker.pickImage(source: ImageSource.gallery);
        if (pickedImage != null) {
          image = File(pickedImage.path);
          uploadProfileImage();
          setState(() {});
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
            image = File(pickedImage.path);
            uploadProfileImage();
            setState(() {});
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

  bool isImageLoading = false;

  Future<void> uploadProfileImage() async {
    isImageLoading = true;
    update();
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
      imageUrl = uploadImageResponse.body?[0] ?? "";
      print("IMAGE:::::${uploadImageResponse.body}");
      isImageLoading = false;
      update();
    } else {
      isImageLoading = false;
      update();
    }
  }

  Future<void> sendMessageApi(
      int chatId, String message, int messageType) async {
    isConfirmLoading.value = true;
    update();
    final request = SendMessageRequest(
        chatRoom: chatId, message: message, messageType: messageType);
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.sendMessage, request.toJson());
    otpVerificationResponse = OtpVerificationResponse.fromJson(response!.data);
    if (otpVerificationResponse.code == 200) {
      isConfirmLoading.value = false;
      Get.back(closeOverlays: true);
      update();
      updateLoadProgressApi().then((value) {
        loadDetailApi();
        confirmationDialog(Get.context);
      });
    } else {
      isConfirmLoading.value = false;
      update();
    }
    print("acceptRejectApi api is hit--->${response.toString()}");
  }

  confirmationCodeBottomSheet(context) {
    return showModalBottomSheet(
        backgroundColor: Colors.white,
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(4.h), topLeft: Radius.circular(4.h))),
        context: context,
        builder: (context) {
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return AnimatedPadding(
              duration: const Duration(milliseconds: 100),
              curve: Curves.decelerate,
              padding: MediaQuery.of(context).viewInsets,
              child: DraggableScrollableSheet(
                  expand: false,
                  initialChildSize: 0.42,
                  builder: (context, myScrollController) {
                    return GestureDetector(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                      },
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 2.h,
                              ),
                              Text(
                                "Load Confirmation Code",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(
                                height: 2.h,
                              ),
                              Center(
                                child: Text(
                                  "Please chat with user to get the load",
                                  style: TextStyle(
                                    color: HexColor("#707070"),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Center(
                                child: Text(
                                  "confirmation code",
                                  style: TextStyle(
                                    color: HexColor("#707070"),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 4.h,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 14.w),
                                child: PinCodeTextField(
                                    keyboardType: TextInputType.number,
                                    appContext: context,
                                    length: 4,
                                    obscureText: false,
                                    dialogConfig: DialogConfig(
                                      dialogContent: "Do you want to paste ",
                                      dialogTitle: "Paste OTP",
                                    ),
                                    pastedTextStyle: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    pinTheme: PinTheme(
                                      inactiveColor: Colors.black,
                                      borderWidth: 0.6,
                                      activeBorderWidth: 0.6,
                                      inactiveBorderWidth: 0.6,
                                      selectedColor: Colors.black,
                                      activeColor: Colors.black,
                                      shape: PinCodeFieldShape.box,
                                      borderRadius:
                                          BorderRadius.circular(1.4.h),
                                      inactiveFillColor: Colors.white,
                                      fieldHeight: 6.4.h,
                                      fieldWidth: 13.8.w,
                                      selectedFillColor: Colors.white,
                                      activeFillColor: Colors.white,
                                    ),
                                    onChanged: (value) {
                                      otpNumber = value;
                                      print("numberon ::::$otpNumber");

                                      update();
                                    },
                                    onCompleted: (pin) {
                                      otpNumber = pin;
                                      print("number ::::$otpNumber");
                                      update();
                                    },
                                    beforeTextPaste: (String? text) {
                                      return true;
                                    }),
                              ),
                              SizedBox(
                                height: 2.h,
                              ),
                              Obx(() => isConfirmLoading.value == true
                                  ? Center(
                                      child: CircularProgressIndicator(
                                          color: primaryBlueColor))
                                  : SubmitButtonHelper(
                                      text: "Submit",
                                      onTap: () {
                                        if (otpNumber.toString().length < 4) {
                                          DioClient.get().toast(
                                              "Please enter a valid code");
                                        } else {
                                          confirmDelivery(otpNumber);
                                        }
                                      })),
                              SizedBox(
                                height: 2.h,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.back();
                                },
                                child: Center(
                                    child: TextWidget(
                                  text: "Cancel",
                                  size: 12.sp,
                                  bold: FontWeight.w600,
                                  color: HexColor("#FF6801"),
                                )),
                              ),
                              SizedBox(
                                height: 2.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            );
          });
        });
  }

  loadImageBottomSheet(context) {
    return showModalBottomSheet(
        backgroundColor: Colors.white,
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(4.h), topLeft: Radius.circular(4.h))),
        context: context,
        builder: (context) {
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return AnimatedPadding(
                duration: const Duration(milliseconds: 100),
                curve: Curves.decelerate,
                padding: MediaQuery.of(context).viewInsets,
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                  },
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 2.h,
                          ),
                          Text(
                            "Upload Load Image",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          SizedBox(
                            height: 8.h,
                            child: ListView.builder(
                                itemCount: 2,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, i) {
                                  return GestureDetector(
                                    onTap: () {
                                      if (i == 0) {
                                        imgFromCamera(setState);
                                      } else {
                                        imgFromGallery(setState);
                                      }
                                    },
                                    child: Container(
                                      width: 18.w,
                                      margin: EdgeInsets.only(right: 4.w),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(2.h)),
                                          color: primaryBlueColor
                                              .withOpacity(0.1)),
                                      child: Padding(
                                        padding: EdgeInsets.all(1.6.h),
                                        child: SvgPicture.asset(i == 0
                                            ? 'assets/images/camera_icon_load.svg'
                                            : 'assets/images/gallery_icon_load.svg'),
                                      ),
                                    ),
                                  );
                                }),
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          image == null
                              ? DottedBorder(
                                  options: RectDottedBorderOptions(
                                    dashPattern: const [6, 4],
                                    color: hintTextColor,
                                    strokeWidth: 0.2.w,
                                  ),
                                  child: SizedBox(
                                    height: 22.h,
                                    width: double.infinity,
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                              "assets/images/add_image.svg"),
                                          SizedBox(height: 2.h),
                                          TextWidget(
                                              text: "Take or Upload Image",
                                              size: 12.sp,
                                              alignment: TextAlign.center,
                                              color: HexColor('#C9C9C9'),
                                              bold: FontWeight.w400),
                                        ],
                                      ),
                                    ),
                                  ))
                              : Container(
                                  height: 22.h,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(2.h)),
                                      image: DecorationImage(
                                          image: FileImage(image ?? File('')),
                                          fit: BoxFit.cover)),
                                ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Obx(() => isConfirmLoading.value == true
                              ? Center(
                                  child: CircularProgressIndicator(
                                      color: primaryBlueColor))
                              : SubmitButtonHelper(
                                  text: "Submit",
                                  onTap: () {
                                    if (image == null) {
                                      DioClient.get()
                                          .toast("Please upload image");
                                      return;
                                    }
                                    if (isImageLoading == true) {
                                      DioClient.get().toast('Loading...');
                                      return;
                                    }
                                    sendMessageApi(
                                        loadDetailResponse.body?.bookedBy
                                                ?.userChatRoomId ??
                                            0,
                                        imageUrl,
                                        1);
                                  })),
                          SizedBox(
                            height: 2.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Center(
                                child: TextWidget(
                              text: "Back",
                              size: 12.sp,
                              bold: FontWeight.w600,
                              color: HexColor("#FF6801"),
                            )),
                          ),
                          SizedBox(height: 2.h)
                        ],
                      ),
                    ),
                  ),
                ));
          });
        });
  }

  WaybillResponseModel? waybillResponseModel;

  RxBool isWaybillLoading = false.obs;

  Future<void> getWaybillData() async {
    isWaybillLoading.value = true;
    update();
    try {
      final response =
          await DioClient.get().dioGetMethod(ApiUrl.getWaybillData(loadId));
      log("Waybill Data: ${response?.data}");

      if (response?.data['code'] == 200) {
        waybillResponseModel = WaybillResponseModel.fromJson(response?.data);
      } else {
        DioClient.get()
            .toast(response?.data['message'] ?? "Failed to load waybill");
      }
    } catch (e) {
      DioClient.get().toast("Error fetching waybill: $e");
    }
    isWaybillLoading.value = false;
    update();
  }

  Future<void> downloadWaybillPdf() async {
    try {
      final token = await PreferenceManager.get().getAccessToken();

      final dir =
          await getTemporaryDirectory(); // or getApplicationDocumentsDirectory();
      final filePath = "${dir.path}/waybill_${loadId}.pdf";

      final dio = Dio();
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.download(
        "${ApiUrl.base}${ApiUrl.getWaybillPdf(loadId)}",
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print(
                "Download progress: ${(received / total * 100).toStringAsFixed(0)}%");
          }
        },
      );

      if (response.statusCode == 200) {
        DioClient.get().toast("Download complete");
        OpenFile.open(filePath); // Opens with default viewer
      } else {
        DioClient.get().toast("Download failed: ${response.statusCode}");
      }
    } catch (e) {
      print("Download error: $e");
      DioClient.get().toast("Failed to download PDF");
    }
  }
}
