/*
 * @Author: wangdazhuang
 * @Date: 2024-11-02 15:35:57
 * @LastEditTime: 2024-11-22 17:45:59
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/model/community/community_release_content_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';

class CommunityReleaseContentModel {
  int? type; //类型 0-文章 1-图片 2-视频
  String? identifier;

  CommunityReleaseContentModel.addText(int this.type, String this.identifier);

  CommunityReleaseContentModel.addImage(int this.type, String this.identifier);

  CommunityReleaseContentModel.addVideo(
    int this.type,
  );

  CommunityReleaseContentModel({
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}..put('type', type);
  }

  CommunityReleaseContentModel.fromJson(Map<String, dynamic> json) {
    type = json.asInt('type');
  }

  static CommunityReleaseContentModel toBean(dynamic json) =>
      CommunityReleaseContentModel.fromJson(json);
}
