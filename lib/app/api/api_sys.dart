/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-07-26 19:54:40
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/api/api_sys.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  /// 系统消息
  Future<List<SystemNoticeModel>?> fetchSystemNotice(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取AI链接
  Future<String?> fetchAILink({CancelToken? cancelToken}) async {
    try {
      final resp = await httpInstance.get(
        url: "aiboxNew/getJumpLink",
        token: cancelToken,
      );
      if (resp case {'data': String url}) {
        final localStore = Get.find<StorageService>();
        await localStore.updateAiLink(url);
        return url;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  ///检查更新
  Future<AppUpdateModel?> checkVersion() async {
    try {
      final versionModel = await httpInstance.get<AppUpdateModel>(
          url: 'sys/version/update', complete: AppUpdateModel.fromJson);
      if (versionModel is AppUpdateModel &&
          versionModel.hasNewVersion == true) {
        return versionModel;
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
