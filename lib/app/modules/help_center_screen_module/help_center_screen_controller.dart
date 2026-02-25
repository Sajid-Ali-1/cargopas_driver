import 'package:get/get.dart';

import '../../../api_collection/api_url_collection.dart';
import '../../../api_collection/dio_api_method.dart';
import '../../api_models/getFaqs_model/GetFQASResponse.dart';

class HelpCenterScreenController extends GetxController {
  List<bool> expanded = List.generate(10, (index) => false);
  GetFaqsResponse getFaqsResponse = GetFaqsResponse();

  @override
  void onInit() {
    getFaqsApi();
    super.onInit();
  }

  Future<void> getFaqsApi() async {
    var response = await DioClient.get().dioGetMethod(ApiUrl.getFaqs);
    getFaqsResponse = GetFaqsResponse.fromJson(response!.data);
    if (getFaqsResponse.code == 200) {
      expanded = List.filled(getFaqsResponse.body?.length ?? 0, false);
      print("getFaqsResponse::::${getFaqsResponse.toJson()}");
    }
    update();
  }
}
