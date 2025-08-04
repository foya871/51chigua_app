import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/community_content_model.dart';
import 'package:chigua_app/app/model/community/community_release_content_model.dart';
import 'package:chigua_app/app/model/community/community_release_model.dart';
import 'package:chigua_app/app/model/community/community_subscribe_model.dart';
import 'package:chigua_app/app/model/community/community_video_model.dart';
import 'package:chigua_app/app/model/community/topic_model.dart';
import 'package:chigua_app/app/model/image_upload_resp_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/easy_toast.dart';
import 'package:chigua_app/common/components/image_picker/easy_image_picker.dart';
import 'package:chigua_app/common/http/api_service.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class CommunityReleasePageController extends GetxController {
  TextEditingController textEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  final int maxLength = 50;
  var communitySubscribeList = <CommunitySubscribeModel>[].obs;
  var communityReleaseContentList = <CommunityReleaseContentModel>[].obs;
  var communityContentList = <CommunityContentModel>[].obs;
  var releaseContentList = <CommunityContentModel>[];
  var communityRelease = CommunityReleaseModel.fromJson({}).obs;
  var topic = TopicModel.fromJson({}).obs;
  var video = CommunityVideoModel.fromJson({}).obs;
  final us = Get.find<UserService>().user;

  @override
  void onInit() {
    communitySubscribeList.add(CommunitySubscribeModel.addData(1, '免费', true));
    communitySubscribeList.add(CommunitySubscribeModel.addData(1, '付费', false));
    communityRelease.value.dynamicMark = 1;
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onClose() {
    textEditingController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  Future getCheck(int index) async {
    if (index == 1) {
      if (us.vipType == 0) {
        EasyToast.show('永久及以上会员才可设置');
        return;
      }
    }
    communityRelease.value.dynamicMark = index + 1;
    for (var i = 0; i < communitySubscribeList.length; i++) {
      communitySubscribeList[i].isSelected = false;
    }
    communitySubscribeList[index].isSelected = true;
    communitySubscribeList.refresh();
  }

  Future addContent(int index) async {
    final identifier = DateTime.now().millisecondsSinceEpoch.toString();
    if (index == 0) {
      if (isVideoWidget()) {
        communityReleaseContentList.insert(
            communityReleaseContentList.length - 1,
            CommunityReleaseContentModel.addText(index, identifier));
      } else {
        communityReleaseContentList
            .add(CommunityReleaseContentModel.addText(index, identifier));
      }
      communityContentList
          .add(CommunityContentModel.addText(0, '', identifier));
    } else if (index == 1) {
      if (isVideoWidget()) {
        communityReleaseContentList.insert(
            communityReleaseContentList.length - 1,
            CommunityReleaseContentModel.addImage(index, identifier));
      } else {
        communityReleaseContentList
            .add(CommunityReleaseContentModel.addImage(index, identifier));
      }
      communityContentList
          .add(CommunityContentModel.addImages(1, [], identifier));
    } else if (index == 2) {
      if (!isVideoWidget()) {
        communityReleaseContentList
            .add(CommunityReleaseContentModel.addVideo(index));
      }
    }
  }

  Future setTopic(TopicModel item) async {
    topic.update((topic) {
      topic?.id = item.id;
      topic?.name = item.name;
    });
    topic.refresh();
    communityRelease.value.topic = topic.value;
  }

  bool isVideoWidget() {
    bool hasVideoWidget = false;
    for (int i = 0; i < communityReleaseContentList.length; i++) {
      if (communityReleaseContentList[i].type == 2) {
        hasVideoWidget = true;
      }
    }
    return hasVideoWidget;
  }

  ///添加或者更新操作
  Future updateOrAddText(
      CommunityReleaseContentModel model, String text) async {
    CommunityContentModel? item = communityContentList
        .firstWhereOrNull((v) => v.identifier == model.identifier);
    if (item == null) {
      // 添加操作
      communityContentList
          .add(CommunityContentModel.addText(0, text, model.identifier));
    } else {
      //修改操作
      item.text = text;
    }
  }

  Future addImages(
      CommunityReleaseContentModel model, List<String> images) async {
    CommunityContentModel? item = communityContentList
        .firstWhereOrNull((v) => v.identifier == model.identifier);
    if (item == null) {
      if (images.isNotEmpty) {
        communityContentList
            .add(CommunityContentModel.addImages(1, images, model.identifier));
      }
    } else {
      item.images = images;
    }
  }

  Future addVideo(Map map) async {
    video.value.id = map["id"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
  }

  Future release() async {
    if (communityRelease.value.topic == null) {
      EasyToast.show('话题不能为空');
      return;
    }
    if (communityRelease.value.title!.isEmpty) {
      EasyToast.show('标题不能为空');
      return;
    }

    releaseContentList.clear();
    for (int i = 0; i < communityContentList.length; i++) {
      if (communityContentList[i].type == 0 &&
          communityContentList[i].text != null &&
          communityContentList[i].text!.isNotEmpty) {
        releaseContentList.add(communityContentList[i]);
      } else if (communityContentList[i].type == 1 &&
          communityContentList[i].images != null &&
          communityContentList[i].images!.isNotEmpty) {
        releaseContentList.add(communityContentList[i]);
      }
    }

    if (video.value.videoUrl!.isNotEmpty) {
      releaseContentList.add(CommunityContentModel.addVideo(2, video.value));
    }

    if (releaseContentList.isEmpty) {
      EasyToast.show('请上传图片或视频');
      return;
    }
    communityRelease.value.contents = releaseContentList;

    final result = await Api.communityRelease(bean: communityRelease.value);

    if (result) {
      EasyToast.show('发布成功');
      Get.back();
    }
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  var localFilePath = '';
  var seconds = 0;
  var nnn = 0;
  var count = 0;
  var taskId = '';
  var id = '';
  var videoUri = '';
  List<List<Uint8List>> segments = List<List<Uint8List>>.of([]);
  List<CancelToken> tokenList = List<CancelToken>.of([]);
  var segmentNum = 0;
  static const PERM = 1.5;
  static const PERSIZE = 1.5 * 1024 * 1024;
  static const MAXASYNCNUM = 5;

  Future pickSingleVideo() async {
    updateLocalVideo('');
    final video = await EasyImagePicker.pickSingleVideoGrant();
    final bytes = await video?.bytes;
    if (bytes != null && video != null) {
      //选择到了视频
      updateLocalVideo(video.path);
      resizeVideoData(bytes, textEditingController.text, videoName: video.name);
    }
  }

  //更新本地视路径
  void updateLocalVideo(String filepath) {
    localFilePath = filepath;
    seconds = 0;
    update();
  }

  void resizeVideoData(Uint8List bytes, String title, {String? videoName}) {
    nnn = 0;
    final m = bytes.length / 1024 / 1024;
    logger.d('file size:${m}MB');
    const M = PERM;
    final ccc = m % M == 0;
    if (ccc) {
      nnn = (m / M).toInt();
    } else {
      nnn = (m / M).toInt() + 1;
    }
    List<Uint8List> bytesList = [];
// ignore: non_constant_identifier_names
    final BYTESPER = PERSIZE.toInt();
    for (int i = 0; i < nnn; i++) {
      final start = i * BYTESPER;
      final end = i < nnn - 1
          ? (i + 1) * BYTESPER
          : ccc
              ? (i + 1) * BYTESPER
              : bytes.length;
      final item = bytes.sublist(start, end);
      bytesList.add(item);
    }
    count = bytesList.length;
    String name = videoName?.split(".").first ?? '';
    taskId = Utils.md5String(name);

    /// 分片上传
    upload2ServerAction(bytesList, title, videoName: videoName);
  }

  void upload2ServerAction(List<Uint8List> bytesList, String title,
      {String? videoName}) async {
    const N = MAXASYNCNUM;
    final arr = bytesList.slices(N).toList();
    segments = arr;
    segmentNum = arr.length;
    uploadVideoData(title: title);
  }

  ///每N个开一条线程去上传
  Future uploadVideoData({required String title}) async {
    final current = segments.length - segmentNum;
    final total = segments.length;
    final percent = ((current / total) * 100).toDouble().toStringAsFixed(2);
    SmartDialog.showLoading(msg: "$percent%", alignment: Alignment.center);
    if (segmentNum >= 1) {
      final index = segments.length - segmentNum;
      final bytesList = segments[index];

      final tasks = bytesList.map(
        (e) {
          final token = CancelToken();
          tokenList.add(token);
          final iii = bytesList.indexOf(e);
          final pos = index * MAXASYNCNUM + iii;
          return task(bytes: e, token: token, pos: pos, taskId: taskId);
        },
      ).toList();
      final resp = await compute(_uploadSegmentsAction, tasks);
      if (resp != true) {
        uploadFailure();
        return;
      }
      if (segmentNum == 1) {
        videoOk(title: title);
        return;
      }
      segmentNum--;
      uploadVideoData(title: title);
    } else {
      videoOk(title: title);
    }
  }

  /// 构建任务
  Future task(
      {required Uint8List bytes,
      required CancelToken token,
      required int pos,
      required String taskId}) {
    return httpInstance.multiPartFormPost(
      url: "upload/video",
      isVideo: true,
      token: token,
      file: bytes,
      body: {
        "pos": pos,
        "taskId": taskId,
      },
    );
  }

  ///每N个开条线程处理一次
  Future<bool?> _uploadSegmentsAction(List<Future<dynamic>> tasks) async {
    try {
      final resp = await Future.wait(tasks);
      if (resp.isEmpty) {
        return false;
      }
      if (id.isEmpty) {
        _setUriAndId(resp[0]);
      }
      final success = resp.every((e) {
        final s =
            e != null && e is Map && e.keys.contains("id") && e["id"] != null;
        return s;
      });

      if (success == false) {
        uploadFailure();
      }
      return success;
    } catch (_) {
      uploadFailure();
      return false;
    }
  }

  void uploadFailure() {
    SmartDialog.dismiss();
    SmartDialog.showToast("失败，请重试!", alignment: Alignment.center);
  }

  ///合成视频
  Future videoOk({required String title}) async {
    assert(id.isNotEmpty && title.isNotEmpty && taskId.isNotEmpty,
        "videoOk required paramters not found");
    try {
      await httpInstance.post(url: "upload/videoOk", isFile: true, body: {
        "checkSum": taskId,
        "id": id,
        "title": title,
        "type": 1,
      });
      SmartDialog.dismiss();
      SmartDialog.showToast("上传成功!", alignment: Alignment.center);
    } catch (_) {
      uploadFailure();
    }
  }

  void _setUriAndId(dynamic resp) {
    if (resp is Map && resp["id"] != null) {
      id = resp["id"];
      videoUri = resp["videoUri"];
    }
  }

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  var cover = ''.obs;

  Future pickImage(int index) async {
    final imageFile = index == 2
        ? await EasyImagePicker.pickSingleImageGrantCamera()
        : await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      uploadCover(bytes);
    }
  }

  Future uploadCover(Uint8List bytes) async {
    SmartDialog.showLoading(msg: "正在上传中...", alignment: Alignment.center);
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      SmartDialog.dismiss();
      if (resp != null) {
        cover.value = resp.fileName ?? '';
        video.value.coverImg = cover.value;
      }
      SmartDialog.showToast("上传成功", alignment: Alignment.center);
    } catch (_) {
      SmartDialog.showToast("上传失败", alignment: Alignment.center);
    }
  }
}
