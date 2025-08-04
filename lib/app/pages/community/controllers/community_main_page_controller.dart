import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/community_classify_model.dart';
import 'package:get/get.dart';

class CommunityMainPageController extends GetxController {
  var tabs = <CommunityClassifyModel>[].obs;

  @override
  void onInit() {
    getCommunityClassify();
    super.onInit();
  }

  Future getCommunityClassify() async {
    final result = await Api.getCommunityClassify();

    tabs.add(CommunityClassifyModel.attention());
    tabs.add(CommunityClassifyModel.recommend());
    if (result != null) {
      tabs.addAll(result);
    }
  }
}
