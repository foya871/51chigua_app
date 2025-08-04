import 'package:chigua_app/app/pages/shi_pin/controllers/gossip_rank_history_page_controller.dart';
import 'package:get/get.dart';

class GossipRankHistoryPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GossipRankHistoryPageController());
  }
}
