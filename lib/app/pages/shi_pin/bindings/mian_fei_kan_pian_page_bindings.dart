import 'package:chigua_app/app/pages/shi_pin/controllers/mian_fei_kan_pian_page_controller.dart';
import 'package:get/get.dart';

class MianFeiKanPianPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MianFeiKanPianPageController());
  }
}
