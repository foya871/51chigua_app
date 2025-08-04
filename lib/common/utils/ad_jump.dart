import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' as ddd;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:install_plugin/install_plugin.dart';
import 'package:universal_html/html.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../app/api/api.dart';
import '../../app/model/pay/recharge_request_model.dart';
import '../../app/pages/webview/webview_page.dart';
import '../../app/routes/routes.dart';
import '../../app/routes/routes_parameters_jump.dart';
import '../../app/services/storage_service.dart';
import '../../app/services/user_service.dart';
import '../../env/environment_service.dart';
import '../components/ad/ad_info_model.dart';
import '../components/dialog.dart';
import '../components/diolog/loading/loading_view.dart';
import '../components/easy_toast.dart';
import '../http/api_service.dart';
import 'enum.dart';
import 'file_downloader.dart';
import 'logger.dart';

const urlPrefix = 'cg://cg/';

abstract class JumpProtocolEnum {
  //长视频 "cg://cg/video?videoId=123"
  static const video = 'video';

  //活动 "cg://cg/activity?url=https://www.baidu.com";
  static const activity = "activity";

  //会员  "cg://cg/rech";
  static const rech = 'rech';

  //钱包  "cg://cg/wall";
  static const wall = 'wall';

  //分享  "cg://cg/share";
  static const share = 'share';

  //加群  "cg://cg/group";
  static const group = 'group';

  //博主主页  "cg://cg/blogger?bloggerId=123";
  static const blogger = 'blogger';

  //AI

  static const ai = 'ai';

// //游戏"cg://cg/game?gameId=123";
// static const game = 'game';
}

//点击上报
void clickAdReport(params) async {
  await httpInstance.post(url: 'sys/click/upload', body: params);
}

//点击上报
void _reportAd({required String adId}) => httpInstance.post(
      url: 'all/ad/click/report',
      body: {"id": adId},
    );

// 跳转外部链接
void jumpExternalAddress(String url, params) async {
  if (params != null) {
    clickAdReport(params);
  }
  Uri? path = Uri.tryParse(url);
  if (path == null) {
    logger.d('jumpExternalAddress bad url');
    return;
  }
  if (kIsWeb) {
    window.open(url, '_blank');
    return;
  }
  try {
    if (!await canLaunchUrl(path)) {
      logger.d('jumpExternalAddress can not launch url:$url');
      return;
    }

    if (!await launchUrl(path, mode: LaunchMode.externalApplication)) {
      logger.d('jumpExternalAddress launch fail url:$url');
    }
  } catch (e) {
    logger.d('jumpExternalAddress launch fail url:$url e:$e');
  }
}

//跳转内部
void jumpInternalAddress(String url) {
  final adJumpAddress = url.substring(urlPrefix.length);
  if (adJumpAddress.startsWith(JumpProtocolEnum.video)) {
    final videoId = url.split('=')[1];
    //跳视频播放
    Get.toPlayVideo(videoId: int.parse(videoId));
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.blogger)) {
    final id = url.split('=')[1];
    //跳博主详情
    Get.toBloggerDetail(userId: int.parse(id));
    return;
  }

  // if (adJumpAddress.startsWith(JumpProtocolEnum.game)) {
  //   final id = url.split('=')[1];
  //   //游戏详情
  //   ddd.Navigator.push(
  //     Get.context!,
  //     MaterialPageRoute(
  //       builder: (context) => GameDetailViewPage(
  //         id: int.parse(id),
  //       ),
  //     ),
  //   );
  //   return;
  // }

  if (adJumpAddress.startsWith(JumpProtocolEnum.activity)) {
    //跳活动
    final storageService = Get.find<StorageService>();
    final token = storageService.token;
    final jumpurl = '${url.split('=')[1]}?token=$token';
    ddd.Navigator.push(
      Get.context!,
      MaterialPageRoute(builder: (BuildContext context) {
        return AppWebViewPage(
          url: jumpurl,
        );
      }),
    );
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.rech)) {
    //跳会员
    Get.toMembershipCenter(tabIndex: 0);
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.wall)) {
    //跳钱包
    Get.toMembershipCenter(tabIndex: 1);
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.share)) {
    //跳分享
    Get.toNamed(Routes.mine_earn_by_sharing);
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.group)) {
    //跳加群
    Get.toNamed(Routes.mine_join_group);
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.ai)) {
    //跳AI
    jump2Ai();
    return;
  }
}

///在线客服
Future kOnLineService({String onLineServiceUrl = ""}) async {
  String url = onLineServiceUrl;
  if (url == "" || url.trim().isEmpty) {
    final us = Get.find<UserService>();
    if (us.url.isEmpty) {
      return;
    }
    url = (Environment.kbaseAPI + us.url).replaceFirst("api//", "");
  }

  // ddd.Navigator.push(
  //   Get.context!,
  //   MaterialPageRoute(builder: (BuildContext context) {
  //     return AppWebViewPage(
  //       url: url,
  //     );
  //   }),
  // );
  WindowBase? newWindow;
  if (kIsWeb) {
    newWindow = window.open('', '_blank');
  }
  await Future.delayed(const Duration(milliseconds: 100), () {});
  if (kIsWeb) {
    newWindow?.location.href = url;
  } else {
    // jumpExternalAddress(url, null);
    launchUrl(Uri.parse(url), mode: LaunchMode.inAppWebView);
  }
}

// void kAdjump(dynamic ad, adId, [type = 1]) {
//   final params = adId == 0 ? null : {'adId': adId, 'type': type};
//   if (ad == null) return;
//   if (ad is String) {
//     if (ad.startsWith(urlPrefix)) {
//       //跳内部
//       jumpInternalAddress(ad);
//     } else {
//       jumpExternalAddress(ad, params);
//     }
//   }
//   if (ad is AdInfoModel && ad.adJump != null) {
//     if (ad.adJump!.startsWith(urlPrefix)) {
//       //跳内部
//       jumpInternalAddress(ad.adJump!);
//     } else {
//       jumpExternalAddress(ad.adJump!, params);
//     }
//   }
// }

// 返回true 表示获取支付链接成功(如果是金币表示支付成功)
// 返回null，表示获取支付链接失败
Future<bool?> submitAndJumpPayUrl(
  RechargeRequestModel req, {
  bool updateUserIfBalanceSuccess = true,
}) async {
  WindowBase? newWindow;
  if (kIsWeb && req.rechType != 0) {
    newWindow = window.open('', '_blank');
  }
  final resp = await Api.submitRecharge(req);
  if (resp == null) return null;
  if (req.isBalanceRechType) {
    if (updateUserIfBalanceSuccess) {
      Get.find<UserService>().updateAll();
    }
    return true;
  }

  if (kIsWeb && req.rechType != 0) {
    newWindow?.location.href = resp.url;
  } else {
    jumpExternalAddress(resp.url, null);
  }
  return true;
}

void jump2Ai() {
  final localStore = Get.find<StorageService>();

  ///跳转AI
  final token = localStore.token ?? '';
  final aiLink = localStore.aiLink ?? '';
  if (aiLink.isEmpty) {
    showToast('ai链接非法!');
    return;
  }

  if (token.isEmpty) {
    showToast('token非法!');
    return;
  }

  //https://16sui.jhai.work
  final url = '$aiLink?token=$token&app=51cg';
  _jumpInnnerWebView(jumUrl: url);
}

void _jumpInnnerWebView({required String jumUrl}) {
  ddd.Navigator.push(
    Get.context!,
    MaterialPageRoute(builder: (BuildContext context) {
      return AppWebViewPage(
        url: jumUrl,
      );
    }),
  );
}

void kAdjump(AdInfoModel ad) {
  if (ad.adJump.startsWith(urlPrefix)) {
    //跳内部
    jumpInternalAddress(ad.adJump);
  } else {
    jumpExternalURL(
      ad.adJump,
      adId: ad.adId,
    );
  }
}

// 跳转外部链接
void jumpExternalURL(
  String url, {
  String? adId,
}) async {
  if (adId != null) _reportAd(adId: adId);
  if (GetPlatform.isAndroid && url.contains(".apk")) {
    ///站内下载apk包
    var percentage = 0.0.obs;
    final res = await LoadingView.singleton.wrapWidget(
      context: Get.context!,
      background: Colors.black.withValues(alpha: 0.5),
      color: Colors.white,
      child: Obx(
        () => ddd.Text(
          '下载中:${percentage.value.toStringAsFixed(2)}%',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      asyncFunction: () async {
        final res = await _androidInnerAppDownloadApk(url, (p) {
          percentage.value = p;
        });
        return res;
      },
    );
    if (res == FileDownloaderResult.fail) {
      EasyToast.show("下载失败，请重试!");
      return;
    }

    if (res == FileDownloaderResult.success) {
      final filePath = await filedownloader.fileSavePathForNative(url);
      final insRes = await InstallPlugin.install(filePath);
      EasyToast.show(insRes['isSuccess'] == true
          ? '安装成功'
          : '安装失败:${insRes['errorMessage'] ?? ''}');
      return;
    }
    return;
  }
  Uri? path = Uri.tryParse(url);
  if (path == null) {
    logger.d('jumpExternalURL bad url');
    return;
  }

  if (kIsWeb) {
    _iosOpenURl(url);
    return;
  }
  try {
    if (!await canLaunchUrl(path)) {
      logger.d('jumpExternalURL can not launch url:$url');
      return;
    }

    if (!await launchUrl(path, mode: LaunchMode.externalApplication)) {
      logger.d('jumpExternalURL launch fail url:$url');
    }
  } catch (e) {
    logger.d('jumpExternalURL launch fail url:$url e:$e');
  }
}

_iosOpenURl(String url) async {
  var newWindow;
  newWindow = window.open(url, '_blank');
  Future.delayed(const Duration(milliseconds: 500), () {
    newWindow.location.href = url;
  });
}

Future<FileDownloaderResult> _androidInnerAppDownloadApk(
    String apkURL, ValueCallback? percent) async {
  // SmartDialog.showLoading(msg: "下载中:0%", alignment: Alignment.center);
  final res = await filedownloader.downloadMediaFile(apkURL,
      onProgress: (count, total) {
    final percentage = (count / total) * 100.0.toDouble();
    percent?.call(percentage);
  });
  return res;
}
