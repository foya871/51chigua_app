import 'package:get/get.dart';

import 'controller.dart';

class GameListByCollectionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GameListByCollectionController());
  }
}
