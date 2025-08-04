import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/comment/comment_send_model.dart';
import 'package:chigua_app/app/model/community/community_content_model.dart';
import 'package:chigua_app/app/model/community/community_info_model.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/easy_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/http/api_service.dart';

class CommunityDetailPageController extends GetxController {
  var dynamicId = 0.obs;
  var community = CommunityModel.fromJson({}).obs;
  // var communityInfoList = <CommunityInfoModel>[].obs;
  // var pictures = <String>[].obs;

  List<CommunityInfoModel> get communityInfoList {
    List<CommunityInfoModel> list = [];

    for (CommunityContentModel content in (community.value.contents ?? [])) {
      switch (content.type) {
        case 0:
          list.add(CommunityInfoModel.addText(0, content.text ?? ''));
          break;
        case 1:
          for (String img in (content.images ?? [])) {
            list.add(CommunityInfoModel.addImage(1, img));
          }
          break;
        case 2:
          list.add(CommunityInfoModel.addVideo(2, content.video!));
          break;
      }
    }
    return list;
  }

  List<String> get pictures {
    List<String> images = [];

    for (CommunityContentModel content in (community.value.contents ?? [])) {
      switch (content.type) {
        case 1:
          images.addAll(content.images ?? []);
          break;
      }
    }

    return images;
  }

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('一起拍砖灌水');

  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;
  final us = Get.find<UserService>().user;
  var shouldShowDialog = 0.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      dynamicId.value = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;
      getDynamicInfo(dynamicId.value);
    }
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
    focusNode.dispose();
    super.onClose();
  }

  Future getDynamicInfo(int dynamicId) async {
    final result = await Api.getDynamicInfo(
      dynamicId: dynamicId,
    );

    if (result != null) {
      // community.value = result;

      if (result.canWatch != true) {
        if (result.reasonType == 1) {
          shouldShowDialog.value = 1;
        } else if (result.reasonType == 2) {
          shouldShowDialog.value = 2;
        }
      }

      // if ((result.contents?.isEmpty ?? true) == true) {
      //   community.value = result;
      //   return;
      // }

      community.value = result;
    }
  }

  Future handleComment() async {
    params.value.content = commTextController.text;
    if (params.value.content!.isEmpty && params.value.img == null) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: '/gossip/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      var isVIP = Get.find<UserService>().isVIP;
      EasyToast.show('评论成功${isVIP ? '' : '请等待审核'}');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  Future communityAttention(int toUserId, bool isAttention) async {
    final result = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (result) {
      bool isAttention = community.value.isAttention!;
      community.update((data) {
        data?.isAttention = !isAttention;
      });
      community.refresh();
    }
  }

  Future communityPraise(int dynamicId, bool like) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: like,
    );
    if (result) {
      int fakeLikes;
      if (like == true) {
        fakeLikes = community.value.fakeLikes! - 1;
      } else {
        fakeLikes = community.value.fakeLikes! + 1;
      }
      bool isLike = community.value.isLike!;
      community.update((data) {
        data?.fakeLikes = fakeLikes;
        data?.isLike = !isLike;
      });
      community.refresh();
    }
  }

  Future communityFavorite(int dynamicId, bool favorite) async {
    final resp = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: favorite,
    );
    if (resp) {
      int fakeFavorites;
      if (favorite == true) {
        fakeFavorites = community.value.fakeFavorites! - 1;
      } else {
        fakeFavorites = community.value.fakeFavorites! + 1;
      }
      bool isFavorite = community.value.isFavorite!;
      community.update((data) {
        data?.fakeLikes = fakeFavorites;
        data?.isFavorite = !isFavorite;
      });
      community.refresh();
    }
  }
}
