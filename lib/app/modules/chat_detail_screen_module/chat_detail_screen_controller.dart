import 'dart:convert';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:flutter/scheduler.dart';
import 'package:http/http.dart' as http;
import 'package:cargopas_driver_v1/app/api_models/otpVerify_model/OtpVerificationResponse.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';
import 'package:socket_io_client/socket_io_client.dart';
import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../../api_collection/shared_prefrences.dart';
import '../../api_models/fileUpload_model/uploadimageResponse.dart';
import '../../api_models/messageList/message_list_response.dart';
import '../../api_models/sendMessage/send_message_request.dart';

class ChatDetailScreenController extends GetxController {
  @override
  void onInit() {
    chatSocket();
    chatId = Get.arguments[0];
    otherUserId = Get.arguments[1];
    print("otherUserId-->$otherUserId");
    otherUserName = Get.arguments[2];
    otherUserProfilePic = Get.arguments[3] ?? "";
    chatMessagesEmit(chatId.toString());
    isLoading = true;
    update();
    getMessageList(chatId.toString());
    super.onInit();
  }

  int chatId = 0;
  int otherUserId = 0;
  bool isImageViewed = false;
  String imageViewUrl = "";
  String otherUserName = "";
  String otherUserProfilePic = "";
  Socket? socket;
  bool isLoading = false;
  bool isDataNull = false;
  ScrollController scrollController = ScrollController();
  MessageListResponse messageListResponse = MessageListResponse();
  TextEditingController chatFieldController = TextEditingController();
  OtpVerificationResponse otpVerificationResponse = OtpVerificationResponse();
  final ImagePicker _picker = ImagePicker();
  bool isCameraAccessDenied = false;
  bool isGalleryAccessDenied = false;
  String imageUrl = "";
  File? image;
  UploadImageResponse uploadImageResponse = UploadImageResponse();

  imgFromCamera() async {
    try {
      final pickedImage = await _picker.pickImage(source: ImageSource.camera);
      if (pickedImage != null) {
        image = File(pickedImage.path);
        uploadProfileImage().then((value) {
          sendMessageApi(chatId, imageUrl, 1);
        });
        update();
      }
    } catch (e) {
      print("exc::${e.toString()}");
      if (isCameraAccessDenied == true) {
        // AppSettings.openDeviceSettings();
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
          uploadProfileImage().then((value) {
            sendMessageApi(chatId, imageUrl, 1);
          });
        }
        update();
      } catch (e) {
        print("exc::${e.toString()}");
        if (isGalleryAccessDenied == true) {
          // AppSettings.openDeviceSettings();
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
            uploadProfileImage().then((value) {
              sendMessageApi(chatId, imageUrl, 1);
            });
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
                  tileColor: Colors.white,
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Photo Library'),
                  onTap: () {
                    imgFromGallery();
                    Navigator.of(context).pop();
                  }),
              ListTile(
                tileColor: Colors.white,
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

  Future<void> uploadProfileImage() async {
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
      // signUpApi();
    }
    update();
  }

  getMessageList(String chatId) async {
    var response = await DioClient.get()
        .dioGetMethod("${ApiUrl.getMessageList}?chat_room=$chatId");
    print("resss--->${response.toString()}");
    messageListResponse = MessageListResponse.fromJson(response!.data);
    if (messageListResponse.code == 200) {
      if (isDataNull == false) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent + 100.h,
            duration: const Duration(
                milliseconds: 500), // Adjust the duration as needed
            curve: Curves.easeInOut,
          );
        });

        isDataNull = true;
      }
      isLoading = false;
      update();
      print("res--->${messageListResponse.toJson()}");
    } else {
      isLoading = false;
      update();
    }
    update();
  }

  Future<void> sendMessageApi(
      int chatId, String message, int messageType) async {
    final request = SendMessageRequest(
        chatRoom: chatId, message: message, messageType: messageType);
    var response = await DioClient.get()
        .dioPostMethod(ApiUrl.sendMessage, request.toJson());
    otpVerificationResponse = OtpVerificationResponse.fromJson(response!.data);
    if (otpVerificationResponse.code == 200) {
      update();
    }
    print("acceptRejectApi api is hit--->${response.toString()}");
  }

  void chatSocket() async {
    socket = io("http://45.33.118.219:4371", <String, dynamic>{
      'autoConnect': true,
      'transports': ['websocket'],
    });
    socket?.connect();
    socket?.onConnect((_) {
      print('New Connection established');
      print("New connection status ${socket?.connected}");
      update();
    });
    socket?.onConnectError((err) => print(err));
    socket?.onError((err) => print(err));
  }

  void chatMessagesEmit(String chatId) {
    socket?.on("returnSendMessage$chatId", (data) async {
      if (data != null) {
        print("returnSendMessageEmit----->>>$data");
        messageListResponse.body ??= Body(updatedChatMessages: [], status: 0);
        final updatedMessage = UpdatedChatMessages(
          id: data["id"],
          chatRoom: data["chat_room"],
          senderId: data["sender_id"],
          receiverId: data["receiver_id"],
          message: data["message"],
          messageType: data["message_type"],
          isRead: data["is_read"],
          createdAt: data["created_at"],
          updatedAt: data["updated_at"],
          deletedAt: data["deleted_at"],
        );
        messageListResponse.body?.updatedChatMessages?.add(updatedMessage);
        if (scrollController.hasClients && !isLoading) {
          SchedulerBinding.instance.addPostFrameCallback((_) {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent + 100.h,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          });
        }

        update();
      }
    });
  }

  /* void chatMessagesEmit(String chatId){
    socket?.on("returnSendMessage$chatId", (data) async{
      if(data != null){
        print("returnSendMessageEmit----->>>$data");
        messageListResponse.body?.add(Body(
            message: data["message"],
            chatRoom: data["chat_room"],
            messageType: data["message_type"],
            receiverId: data["receiver_id"],
            createdAt: data["created_at"],
            id: data["id"],
            senderId: data["sender_id"]
        ));
        if(scrollController.hasClients == true && isLoading == false){
          SchedulerBinding.instance.addPostFrameCallback((_) {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent + 100.h,
              duration: Duration(milliseconds: 500), // Adjust the duration as needed
              curve: Curves.easeInOut,
            );
          });
        }
        update();
      }
    });
  }*/
}
