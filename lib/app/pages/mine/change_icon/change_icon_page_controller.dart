import 'package:android_dynamic_icon/android_dynamic_icon.dart';
import 'package:chigua_app/app/model/common_image_title_model.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:get/get.dart';

class ChangeIconPageController extends GetxController {
  List<CommonImageTitleModel> logoLists = [];
  final _androidDynamicIconPlugin = AndroidDynamicIcon();
  final List<String> iconActivity = [
    'MainActivity',
    'IconOne',
    'IconTwo',
    'IconThree',
    'IconFour',
    'IconFive'
  ];

  @override
  void onInit() {
    AndroidDynamicIcon.initialize(classNames: iconActivity);
    super.onInit();
    initDatas();
  }

  void initDatas() {
    initViewData();
  }

  initViewData() {
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_change_icon_1, title: "天气"));
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_change_icon_2, title: "系统安全"));
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_change_icon_3, title: "表格文件"));
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_change_icon_4, title: "记事本"));
    logoLists.add(CommonImageTitleModel(
        imagePath: AppImagePath.mine_change_icon_5, title: "51吃瓜"));
  }

  changeIcon(int index) async {
    await _androidDynamicIconPlugin
        .changeIcon(classNames: [iconActivity[index + 1], '']);
  }
}
