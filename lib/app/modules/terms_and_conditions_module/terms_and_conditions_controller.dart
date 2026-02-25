import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TermsAndConditionsController extends GetxController {
  late final WebViewController controller;
  int loading = 0;

  @override
  void onInit() {
    super.onInit();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            loading = progress;
            update();
          },
        ),
      )
      ..loadRequest(Uri.parse('https://www.cargopas.com/terms-and-conditions'));
  }
}
