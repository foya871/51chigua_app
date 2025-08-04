part of 'api.dart';

extension ApiCommunity on _Api {
  Future<List<CommunityModel>?> getRankDynamicList() async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/hotRankList',
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> queryPersonVideoByType({
    required int userId,
    required int videoMark,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryPersonVideoByType',
        queryMap: {
          'userId': userId,
          'videoMark': videoMark,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool?> addVideo(
      {required String checkSum,
      required List<String> coverImg,
      required String id,
      int? price,
      int? size,
      required int playTime,
      required List<String> tagTitles,
      required String title,
      required String videoUrl}) async {
    try {
      await httpInstance.post(url: "video/addVideo", body: {
        "checkSum": checkSum,
        "coverImg": coverImg,
        "id": id,
        "playTime": playTime,
        "price": price,
        "size": size,
        "tagTitles": tagTitles,
        "title": title,
        "videoUrl": videoUrl,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  ///获取所有标签
  Future<List<Tags>?> fetchAllVideoTags([int? mark, bool? isRecommend]) async {
    try {
      final res = await httpInstance.get<Tags>(
        url: "video/getVideoTags",
        queryMap: {'mark': mark, 'isRecommend': isRecommend},
        complete: Tags.fromJson,
      );
      return res;
    } catch (_) {
      return null;
    }
  }

  Future<bool> buyCommunity({
    required int dynamicId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/pur",
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

// 评论点赞
  Future<bool?> dynamicCommentLike(int commentId) async {
    try {
      await httpInstance.post(url: 'community/dynamic/comment/saveLike', body: {
        'commentId': commentId,
      });
      return true;
    } catch (e) {
      return null;
    }
  }

  // 取消评论点赞
  Future<bool?> dynamicCommentUnLike(int commentId) async {
    try {
      await httpInstance.post(
        url: 'community/dynamic/comment/unLike',
        body: {'commentId': commentId},
      );
      return true;
    } catch (e) {
      return null;
    }
  }

  // toogle 点赞
  Future<bool?> toogleDynamicCommentLike(int commentId, {required bool? like}) {
    if (like == true) {
      return dynamicCommentUnLike(commentId);
    } else {
      return dynamicCommentLike(commentId);
    }
  }

// 成人资讯评论点赞
  Future<bool?> infoCommentLike(int commentId) async {
    try {
      await httpInstance.post(url: 'infoPromotion/comment/saveLike', body: {
        'commentId': commentId,
      });
      return true;
    } catch (e) {
      return null;
    }
  }

  // 取消评论点赞
  Future<bool?> infoCommentUnLike(int commentId) async {
    try {
      await httpInstance.post(
        url: 'infoPromotion/comment/unLike',
        body: {'commentId': commentId},
      );
      return true;
    } catch (e) {
      return null;
    }
  }

  // toogle 点赞
  Future<bool?> toogleInfocCommentLike(int commentId, {required bool? like}) {
    if (like == true) {
      return infoCommentUnLike(commentId);
    } else {
      return infoCommentLike(commentId);
    }
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<List<CommunityClassifyModel>?> getCommunityClassify() async {
    try {
      final resp = await httpInstance.get<CommunityClassifyModel>(
        url: 'topic/list',
        queryMap: {
          'parent': true,
        },
        complete: CommunityClassifyModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getHotTopic({
    required bool hot,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'hot': hot,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<CommunityTopicModel?> getTopicInfo({
    required String topicId,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/topic/details',
        queryMap: {
          'topicId': topicId,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getAttentionDynamicList({
    required int loadType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'loadType': loadType,
          'isLike': true,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getRecommendDynamicList({
    required int loadType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'loadType': loadType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getDynamicList({
    required int loadType,
    String? classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'loadType': loadType,
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getTopicDynamicList({
    required String classifyId,
    required int loadType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'topicId': classifyId,
          'loadType': loadType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<UserInfo?> getUserInfo({
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.post<UserInfo>(
        url: 'user/base/info',
        body: {"userId": userId},
        complete: UserInfo.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getPersonDynamicList({
    required int userId,
    required int type,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/person/list',
        queryMap: {
          'userId': userId,
          'type': type,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<CommunityModel?> getDynamicInfo({
    required int dynamicId,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {
          'dynamicId': dynamicId,
        },
        complete: CommunityModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityAttention({
    required int toUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = "user/attention/cancel";
      } else {
        apiUrl = "user/attention";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'toUserId': toUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<TopicModel>?> getTopicList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<TopicModel>(
        url: 'topic/list',
        queryMap: {
          'post': true,
          'page': page,
          'pageSize': pageSize,
        },
        complete: TopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> bloggerScore({
    required int score,
    required int toUserId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "user/score",
        body: {
          'score': score,
          'toUserId': toUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> topicSubscribe({
    required String id,
    required bool isFavorite,
  }) async {
    try {
      String apiUrl = '';
      if (isFavorite == true) {
        apiUrl = "topic/cancel/subscribe";
      } else {
        apiUrl = "topic/subscribe";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'id': id,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityPraise({
    required int dynamicId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = '';
      if (isLike == true) {
        apiUrl = "community/dynamic/unLike";
      } else {
        apiUrl = "community/dynamic/like";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityFavorite({
    required int dynamicId,
    required bool isFavorite,
  }) async {
    try {
      String apiUrl = '';
      if (isFavorite == true) {
        apiUrl = "community/dynamic/unFavorite";
      } else {
        apiUrl = "community/dynamic/favorite";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityRelease({
    required CommunityReleaseModel bean,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/release",
        body: bean.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<ArchiveModel>?> getArchiveRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ArchiveModel>(
        url: 'user/archive/queryUserRecords',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ArchiveModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
