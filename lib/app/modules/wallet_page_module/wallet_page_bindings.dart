import 'package:cargopas_driver_v1/app/modules/wallet_page_module/wallet_page_controller.dart';
import 'package:get/get.dart';

class WalletPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WalletPageController());
  }
}
