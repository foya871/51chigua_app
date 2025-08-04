part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 根据classify 查询视频
  Future<List<VideoBaseModel>?> fetchClassifyVideos({
    required int classifyId,
    required int page,
    required int pageSize,
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryClassifyVideos',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyId': classifyId,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 视频详情里的推荐列表数据
  Future<List<VideoBaseModel>?> fetchVideoDetailRcList() async {
    try {
      final resp = await httpInstance.get(
        url: 'video/recommendList',
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询每日折扣视频
  Future<GetDiscountModel?> fetchDiscountVideos() async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryDiscountVideos',
        complete: GetDiscountModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 查询免费视频
  Future<List<VideoBaseModel>?> fetchFreeVideos(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryFreeVideos',
        queryMap: {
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

  // 获取频道的视频
  Future<List<VideoBaseModel>?> fetchStationMore({
    required int stationId,
    required int page,
    required int pageSize,
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getStationMore',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'stationId': stationId,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取直播列表数据
  Future<LivesModel?> getLivesData({
    bool? isHot,
    int? type,
  }) async {
    Map<String, dynamic> queryMap = {};
    if (isHot != null) {
      queryMap['isHot'] = isHot;
    }
    if (type != null) {
      queryMap['type'] = type;
    }
    try {
      final resp = await httpInstance.get(
        url: 'live/list',
        queryMap: queryMap,
        complete: LivesModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
