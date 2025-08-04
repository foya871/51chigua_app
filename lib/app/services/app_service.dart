/*
 * @Author: wangdazhuang
 * @Date: 2024-11-07 21:02:31
 * @LastEditTime: 2024-11-19 17:42:49
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/services/app_service.dart
 */
import 'dart:async';

import 'package:chigua_app/app/api/login.dart';
import 'package:chigua_app/common/utils/m3u8_download/local_server.dart';
import 'package:device_uuid/device_uuid.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../api/api.dart';
import '../model/classify/classify_models.dart';
import '../model/deduct/deduct_models.dart';
import '../../common/utils/logger.dart';
import '../../common/utils/m3u8_download/m3u8_downloader_manager.dart';
import '../../common/utils/uuid.dart';
import 'storage_service.dart';

class AppService extends GetxService {
  // 暂时没有提供obs, 手动update, 有需要再改
  List<ClassifyModel> shiPinTabs = <ClassifyModel>[];
  // 暂时没有提供obs, 手动update, 有需要再改
  DeductTypeModel? deducts;

  // <error>
  Completer<Object?> networkInitCompleter = Completer();

  Future<Object?> sendNetworkInitReq() {
    Future.wait([
      _updateClassifyTabs(),
      // updateDeducts(),
      Api.fetchAILink(),
    ]).then((_) {
      if (shiPinTabs.isEmpty) {
        networkInitCompleter.complete('首页初始化失败');
      } else {
        networkInitCompleter.complete(null);
      }
    }).onError((err, stack) {
      networkInitCompleter.complete(err ?? '初始化失败');
    });
    return networkInitCompleter.future;
  }

  Future<bool> _updateClassifyTabs() async {
    final classify = await Api.fetchVideoClassifyList();
    if (classify != null) {
      shiPinTabs.clear();
      shiPinTabs.addAll(classify);
    }
    return true;
  }
}
