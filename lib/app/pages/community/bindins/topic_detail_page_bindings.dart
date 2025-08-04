import 'package:get/get.dart';
import 'package:chigua_app/app/pages/community/controllers/topic_detail_page_controller.dart';

class TopicDetailPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TopicDetailPageController());
  }
}
