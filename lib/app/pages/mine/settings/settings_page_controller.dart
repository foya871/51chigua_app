import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/image_upload_resp_model.dart';
import 'package:chigua_app/app/model/mine/share_link_model.dart';
import 'package:chigua_app/app/model/mine_advanced_features_model.dart';
import 'package:chigua_app/app/model/user/user_info_model.dart';
import 'package:chigua_app/app/routes/routes.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/announcement/version_update_box.dart';
import 'package:chigua_app/common/components/dialog.dart';
import 'package:chigua_app/common/components/diolog/loading/loading_view.dart';
import 'package:chigua_app/common/components/image_picker/easy_image_picker.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/app_utils.dart';
import 'package:chigua_app/common/utils/loading_dialog.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsPageController extends GetxController {
  var link = ''.obs;
  final String getParameters = Get.parameters['link'] ?? "";
  final userService = Get.find<UserService>();

  TextEditingController userNameTextEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();

  RxList<MineAdvancedFeaturesModel> mineAdvancedFeaturesLists =
      <MineAdvancedFeaturesModel>[].obs;

  var isEnabled = false.obs;
  var imageCachesize = "0 M".obs;
  var version = ''.obs;
  var describe = "".obs;
  var domainPath = "".obs;
  var avatarPath = "".obs;

  @override
  void onInit() {
    link.value = getParameters;
    super.onInit();
    initDatas();
  }

  initDatas() async {
    getImageCacheSize();
    getAppVersion();
    initViewData();
    _getSharedLink();
  }

  initViewData() {
    userNameTextEditingController.text = userService.user.nickName ?? "";
    mineAdvancedFeaturesLists.add(MineAdvancedFeaturesModel(
        title: "账号名称：${userService.user.account}", describe: "切换账号"));
    mineAdvancedFeaturesLists
        .add(MineAdvancedFeaturesModel(title: "联系官方", describe: "查看"));
    describe.value = imageCachesize.value;
    mineAdvancedFeaturesLists.add(
        MineAdvancedFeaturesModel(title: "清除缓存", describe: describe.value));
    describe.value = version.value;
    if (!kIsWeb) {
      mineAdvancedFeaturesLists.add(
          MineAdvancedFeaturesModel(title: "检查更新", describe: describe.value));
    }
  }

  onClick(String title) async {
    if (title.contains('账号名称')) {
      Get.toNamed(Routes.mine_register_login);
      return;
    }
    switch (title) {
      case '修改头像':
        if (!userService.isVIP) {
          showToast("开通任意会员每月可获得5次修改机会");
          return;
        }
        if ((userService.user.modifyNum ?? 0) <= 0) {
          showToast("修改次数不够");
          return;
        }
        uploadAvatar();
        break;
      case '修改用户名':
        if (!userService.isVIP) {
          showToast("开通任意会员每月可获得5次修改机会");
          return;
        }
        if ((userService.user.modifyNum ?? 0) <= 0) {
          showToast("修改次数不够");
          return;
        }
        toggleEnabled();
        break;
      case '联系官方':
        if (link.value.isNotEmpty) {
          jumpExternalAddress(link.value, null);
        }
        break;
      case '清除缓存':
        clearImageCacheSize();
        break;
      case '检查更新':
        final result = await LoadingView.singleton.wrap(
            context: Get.context!,
            asyncFunction: () async {
              return await Api.checkVersion();
            });

        if (result != null && result.hasNewVersion == true) {
          SmartDialog.show(builder: (BuildContext context) {
            return VersionUpdateBox(
                model: result, dismiss: () => SmartDialog.dismiss());
          });
        } else {
          showToast("您的版本是最新的!");
        }
        break;
      case '复制地址':
        AppUtils.copyToClipboard(link.value);
        break;
      case '确认修改':
        if (!userService.isVIP) {
          showToast("开通任意会员每月可获得5次修改机会");
          return;
        }
        if ((userService.user.modifyNum ?? 0) > 0) {
          confirmChangesUserInfo();
        }
        break;
      default:
        break;
    }
  }

  ///切换是否可以输入
  void toggleEnabled() {
    // 代码逻辑部分
    isEnabled.value = !isEnabled.value;
    if (isEnabled.value) {
      // Web 端焦点处理
      if (kIsWeb) {
        // 对于 Web，直接设置焦点，不需要延迟
        focusNode.requestFocus();
        FocusScope.of(Get.context!).requestFocus(focusNode);
        FocusScope.of(Get.context!).nextFocus(); // 如果需要跳到下一个输入框
      } else {
        // 移动端可以使用延迟来确保焦点切换
        focusNode.requestFocus();
        Future.delayed(const Duration(milliseconds: 100), () {
          FocusScope.of(Get.context!).requestFocus(focusNode);
          FocusScope.of(Get.context!).nextFocus(); // 如果需要跳到下一个输入框
        });
      }
    } else {
      focusNode.unfocus();
    }
  }

  ///获取版本信息
  Future<void> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version.value = packageInfo.version;
  }

  ///获取图片大小
  getImageCacheSize() async {
    ImageCache imageCache = PaintingBinding.instance.imageCache;
    int byte = imageCache.currentSizeBytes;
    if (byte >= 0 && byte < 1024) {
      imageCachesize.value = '$byte B';
    }
    if (byte >= 1024 && byte < 1024 * 1024) {
      double size = (byte * 1.0 / 1024);
      String sizeStr = size.toStringAsFixed(2);
      imageCachesize.value = '$sizeStr KB';
    } else {
      double size = (byte * 1.0 / 1024) / 1024;
      String sizeStr = size.toStringAsFixed(2);
      imageCachesize.value = '$sizeStr MB';
    }
  }

  /// 清理图片缓存
  clearImageCacheSize() {
    SmartDialog.showLoading(msg: '加载中...');
    ImageCache imageCache = PaintingBinding.instance.imageCache;
    imageCache.clear();
    getImageCacheSize();
    SmartDialog.dismiss();
  }

  ///上传头像
  uploadAvatar() async {
    final imageFile = await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      postUploadImg(bytes);
    }
  }

  Future postUploadImg(Uint8List bytes) async {
    showCustomDialog(Get.context!, "正在上传中,请稍候..");
    try {
      ImageUploadRspModel? response =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      if (response != null) {
        avatarPath.value = response.fileName ?? "";
      }
    } catch (e) {
      logger.e(e);
    }
    closeDialog(Get.context!);
  }

  ///修改用户信息
  confirmChangesUserInfo() async {
    if (userNameTextEditingController.text.trim().isEmpty) {
      showToast("用户名不能为空");
      return;
    }
    try {
      showCustomDialog(Get.context!, "修改中,请稍候...");
      final response = await Api.modifyUserInformation(
        logo: avatarPath.value,
        nickName: userNameTextEditingController.text.trim(),
      );
      if (response is UserInfo) {
        showToast("修改成功");
        Get.back();
      }
    } catch (e) {
      showToast("修改失败");
      logger.e(e);
    } finally {
      closeDialog(Get.context!);
    }
  }

  ///获取分享链接(截取域名)
  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result is ShareRespModel) {
        final shareUrl = result.url ?? '';
        if (shareUrl.isEmpty) return '';
        Uri uri = Uri.parse(shareUrl);
        domainPath.value =
            uri.host.split('.').length > 2 ? uri.authority : uri.host;
      }
    } catch (e) {
      return null;
    }
  }
}
