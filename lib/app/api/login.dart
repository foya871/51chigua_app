/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-23 14:22:34
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-26 19:38:40
 * @FilePath: /51chigua_app/lib/app/api/login.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:async';
import 'dart:convert';
import 'package:chigua_app/app/model/line/lineModel.dart';
import 'package:chigua_app/common/components/ad/ad_info_model.dart';
import 'package:chigua_app/app/model/user/user_info_model.dart';
import 'package:chigua_app/app/services/storage_service.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/utils/conditional_future.dart';
import 'package:chigua_app/common/utils/logger.dart';

import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

import 'package:flutter/foundation.dart';

import 'package:flutter/services.dart';

import '../../common/http/api_service.dart';

//登录
Future<bool> loginAPI(String deviceId) async {
  String? params;
  if (kIsWeb) {
    var ppp = Uri.base.queryParameters;
    params = jsonEncode(ppp).toString();
  } else {
    final text = await Clipboard.getData(Clipboard.kTextPlain);
    final content = text?.text;
    if (content != null && content.isNotEmpty) {
      logger.d('text from paste board >>> $content');
    }
    params = content;
  }
  final localStore = Get.find<StorageService>();
  try {
    UserInfo? resp = await httpInstance.post<UserInfo>(
        url: "user/traveler",
        body: {
          "deviceId": deviceId,
          'code': params,
          'chCode': const String.fromEnvironment('CHANNEL'),
        },
        complete: UserInfo.fromJson);
    if (resp == null || resp.token?.isEmpty == true) return false;
    localStore.saveUserInfo(resp);
    webSelectline(resp);
    return true;
  } catch (_) {
    return false;
  }
}

//拉取广告
Future<bool> fecthAllAds() async {
  try {
    List<AdInfoModel>? ads = await httpInstance.get(
      url: 'all/ad/place/list',
      complete: AdInfoModel.fromJson,
    );
    if (ads == null) return false;
    final localStore = Get.find<StorageService>();
    await localStore.saveAds(ads);
    return true;

    // AdInfoModel? ads = await httpInstance.get<AdInfoModel>(
    //     url: 'sys/advertisement/list', complete: AdInfoModel.fromJson);
    // if (ads == null) return false;
    // final t = DateTime.now().millisecondsSinceEpoch;
    // final advertisementInfos = ads ?? [];
    // // 过滤掉过期广告
    // List<AdInfoModel> unOverdueAds = advertisementInfos
    //     .where((v) => DateTime.parse(v.adStopTime!).millisecondsSinceEpoch > t)
    //     .toList();
    // ads.advertisementInfos = unOverdueAds;
    // final localStore = Get.find<StorageService>();
    // localStore.setAdvertisement(ads);
    // return true;
  } catch (e) {
    return false;
  }
}

// 图片视频cdn上报
void useFetchLineReport(params) async {
  await httpInstance.post(url: 'sys/reportCdnSelect', body: params);
}

Future<int?> _webSelectFastestLine(List<String> domains) async {
  final option = BaseOptions(connectTimeout: const Duration(seconds: 10));
  final futures = domains.map((e) async {
    try {
      return await Dio(option).get(e);
    } catch (e) {
      return Future.value(null);
    }
  }).toList();
  final fatest = await ConditionalFuture<Response?>(
    futures,
    (res) =>
        res != null &&
        res.statusCode != null &&
        res.statusCode! >= 200 &&
        res.statusCode! < 300,
  ).anyIndexed();

  if (fatest == null) return null;
  return fatest.item1;
}

//图片视频选线
webSelectline(UserInfo user) async {
  try {
    final webline = await httpInstance.get<LineModel>(
      url: 'sys/getImgAndVideoCdnList',
      complete: LineModel.fromJson,
    );
    if (webline is LineModel) {
      final imgCdn = webline.imgCdnList ?? [];
      final videoCdn = webline.videoCdnList ?? [];
      final List<String> domains = imgCdn.map((v) => v.url.toString()).toList();
      final result = await Future.wait([
        _webSelectFastestLine(imgCdn.map((e) => e.domain ?? '').toList()),
        _webSelectFastestLine(videoCdn.map((e) => e.domain ?? '').toList()),
      ]);
      final imgFastest = result[0] != null ? imgCdn[result[0]!] : null;
      final videFastest = result[1] != null ? videoCdn[result[1]!] : null;

      final localStore = Get.find<StorageService>();
      if (imgFastest != null) {
        if (imgFastest.url!.isNotEmpty) {
          domains.remove(imgFastest.url);
          localStore.setDomians(domains);
        }
        user.imgDomain = imgFastest.url;
        // 更新用户信息-图片域名
        localStore.saveUserInfo(user);
      }
      final params = {
        'imgCdnId': imgFastest?.id ?? '',
        'videoCdnId': videFastest?.id ?? ''
      };
      if (params['imgCdnId'] != '' || params['videoCdnId'] != '') {
        useFetchLineReport(params);
      }
    }
  } catch (e) {
    logger.d('webSelectLine exception $e');
  }
}
