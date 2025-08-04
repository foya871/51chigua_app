import 'package:chigua_app/app/model/community/community_content_model.dart';
import 'package:chigua_app/app/model/community/topic_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class CommunityReleaseModel {
  int? dynamicMark; //1-vip，2-付费
  String? title; //动态标题
  TopicModel? topic; //话题
  List<CommunityContentModel>? contents;

  CommunityReleaseModel({
    this.dynamicMark,
    this.title,
    this.topic,
    this.contents,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicMark', dynamicMark)
      ..put('title', title)
      ..put('topic', topic?.toJson())
      ..put('contents', contents?.map((v) => v.toJson()).toList());
  }

  CommunityReleaseModel.fromJson(Map<String, dynamic> json) {
    dynamicMark = json.asInt('dynamicMark');
    title = json.asString('title');
    topic = json.asBean(
        'topic', (v) => TopicModel.fromJson(Map<String, dynamic>.from(v)));
    contents = json.asList<CommunityContentModel>(
        'contents', CommunityContentModel.toBean);
  }

  static CommunityReleaseModel toBean(dynamic json) =>
      CommunityReleaseModel.fromJson(json);
}
