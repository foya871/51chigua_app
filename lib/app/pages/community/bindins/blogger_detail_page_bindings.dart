import 'package:get/get.dart';
import 'package:chigua_app/app/pages/community/controllers/blogger_detail_page_controller.dart';

class BloggerDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BloggerDetailPageController());
  }
}
