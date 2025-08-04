import 'package:chigua_app/app/pages/mine/mine_page_controller.dart';
import 'package:get/get.dart';

import '../../../services/app_service.dart';
import '../../shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';
import '../controllers/shi_pin_tab_controller.dart';
import '../controllers/main_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<ShiPinTabController>(() => ShiPinTabController());
    Get.lazyPut<MinePageController>(() => MinePageController());

    final appService = Get.find<AppService>();
    for (final classify in appService.shiPinTabs) {
      ShiPinTabFactory.bind(classify);
    }
  }
}
