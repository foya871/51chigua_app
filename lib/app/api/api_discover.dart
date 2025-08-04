part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiDiscoverVideoModule on _Api {
  Future<List<DiscoverVideoClassifyModel>> fetchDiscoverVideoClassify() async {
    List<DiscoverVideoClassifyModel> resp = await httpInstance.get(
      url: "video/getTagsClassifyList",
      complete: DiscoverVideoClassifyModel.fromJson,
    );
    return resp;
  }

  Future<List<DiscoverVideoTagModel>> fetchDiscoverVideoTagByClassifyId(
      int classifyId) async {
    List<DiscoverVideoTagModel> resp = await httpInstance.get(
      url: "video/getTagsByClassify",
      complete: DiscoverVideoTagModel.fromJson,
      queryMap: {
        "classifyId": classifyId,
      },
    );
    return resp;
  }
}
