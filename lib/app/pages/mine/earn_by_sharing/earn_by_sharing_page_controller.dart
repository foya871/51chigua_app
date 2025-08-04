import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/mine/share_link_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/save_screen/save_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';

class EarnBySharingPageController extends GetxController {
  final userService = Get.find<UserService>();

  ScreenshotController screenshotController = ScreenshotController();
  var shareUrl = "".obs;

  @override
  void onInit() {
    super.onInit();
    _getSharedLink();
  }

  onCaptureClick(
      BuildContext context, ScreenshotController screenshotController) async {
    SaveScreen.onCaptureClick(context, screenshotController, isBack: false);
  }

  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result is ShareRespModel) {
        shareUrl.value = result.url ?? '';
      }
    } catch (e) {
      return null;
    }
  }
}
