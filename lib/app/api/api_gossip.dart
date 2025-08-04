part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiGossip on _Api {
  // 吃瓜热榜
  Future<List<ChiguaBaseModel>?> fetchGossipHotRank({required int type}) async {
    try {
      final resp = await httpInstance.get(
        url: 'gossip/hot/rank',
        queryMap: {'type': type},
        complete: ChiguaBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 吃瓜列表
  Future<List<ChiguaBaseModel>?> fetchGossipList({
    required int page,
    required int pageSize,
    int? sortType,
    String? checkAt,
    String? title,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'gossip/list',
        queryMap: {
          'checkAt': checkAt,
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          'title': title,
        },
        complete: ChiguaBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
