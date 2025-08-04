/*
 * @Author: wangdazhuang
 * @Date: 2024-11-08 14:06:55
 * @LastEditTime: 2024-11-22 17:39:58
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /51chigua_app/lib/app/model/community/community_content_model.dart
 */
import 'package:chigua_app/app/model/community/community_related_model.dart';
import 'package:chigua_app/app/model/community/community_video_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class CommunityContentModel {
  List<String>? images; //图片
  String? text; //文本内容
  String? image; //图片
  int? type; //动态类型:0-普通 1-图片 2-视频 3-关联帖子
  CommunityRelatedModel? relatedObj;
  CommunityVideoModel? video;
  String? identifier;

  CommunityContentModel.addText(
      int this.type, String this.text, this.identifier);

  CommunityContentModel.addImage(int this.type, String this.image);

  CommunityContentModel.addImages(
      int this.type, List<String> this.images, this.identifier);

  CommunityContentModel.addVideo(int this.type, CommunityVideoModel this.video);

  CommunityContentModel({
    this.images,
    this.text,
    this.type,
    this.relatedObj,
    this.video,
    this.identifier,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('images', images)
      ..put('text', text)
      ..put('type', type)
      ..put('relatedObj', relatedObj)
      ..put('identifier', identifier)
      ..put('video', video);
  }

  CommunityContentModel.fromJson(Map<String, dynamic> json) {
    images = json.asList<String>('images');
    text = json.asString('text');
    type = json.asInt('type');
    relatedObj = json.asBean('relatedObj',
        (v) => CommunityRelatedModel.fromJson(Map<String, dynamic>.from(v)));
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityContentModel toBean(dynamic json) =>
      CommunityContentModel.fromJson(json);
}
