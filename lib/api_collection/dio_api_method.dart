import 'package:cargopas_driver_v1/api_collection/shared_prefrences.dart';
import 'package:cargopas_driver_v1/app/theme/app_colors.dart';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart' as g;
import 'package:sizer/sizer.dart';

import '../app/routes/app_pages.dart';
import 'api_url_collection.dart';

class DioClient {
  DioClient._();

  static DioClient? _instance;

  static DioClient get() {
    _instance ??= DioClient._();
    return _instance!;
  }

  final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiUrl.base,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<Response<dynamic>?> dioGetMethod(String url) async {
    try {
      final token = await PreferenceManager.get().getAccessToken();
      final response = await _dio.get(
        url,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      if (response.statusCode == 200) {
        return response;
      } else {
        toast(response.statusMessage ?? "Unknown Error");
        return null;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await PreferenceManager.get().preferenceClear();
        g.Get.offAllNamed(Routes.LOGIN_SCREEN);
      } else if (e.type == DioExceptionType.connectionTimeout) {
        toast('Check your connection');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        toast('Unable to connect to the server');
      } else if (e.type == DioExceptionType.unknown) {
        toast('No Internet Connection');
      } else {
        toast(e.message ?? 'Request failed');
      }
      return null;
    } catch (e) {
      toast('Unexpected error');
      return null;
    }
  }

  Future<Response<dynamic>?> dioPostMethod(String url, dynamic body) async {
    try {
      final token = await PreferenceManager.get().getAccessToken();
      final response = await _dio.post(
        url,
        data: body,
        options: Options(
          sendTimeout: const Duration(seconds: 5),
          headers: {"Authorization": "Bearer $token"},
        ),
      );
      if (response.statusCode == 200) {
        return response;
      } else {
        toast(response.statusMessage ?? "Unknown Error");
        return null;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await PreferenceManager.get().preferenceClear();
        g.Get.offAllNamed(Routes.LOGIN_SCREEN);
      } else if (e.type == DioExceptionType.connectionTimeout) {
        toast('Check your connection');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        toast('Unable to connect to the server');
      } else if (e.type == DioExceptionType.unknown) {
        toast('No Internet Connection');
      } else {
        toast(e.message ?? 'Request failed');
      }
      return null;
    } catch (e) {
      toast('Unexpected error');
      return null;
    }
  }

  void toast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: whiteColor,
      textColor: primaryBlueColor,
      fontSize: 12.sp,
    );
  }
}
