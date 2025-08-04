import 'package:chigua_app/app/pages/shi_pin/controllers/mei_ri_fu_li_controller.dart';
import 'package:get/get.dart';

class MeiRiFuLiPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MeiRiFuLiController());
  }
}
