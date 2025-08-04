import 'package:json2dart_safe/json2dart.dart';

class InfoPromotionVideoModel {
  String? head; //标头
  int? targetId; //目标id
  String? title; //标题
  int? type; //1-视频 2-漫画

  InfoPromotionVideoModel({
    this.head,
    this.targetId,
    this.title,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('head', head)
      ..put('targetId', targetId)
      ..put('title', title)
      ..put('type', type);
  }

  InfoPromotionVideoModel.fromJson(Map<String, dynamic> json) {
    head = json.asString('head');
    targetId = json.asInt('targetId');
    title = json.asString('title');
    type = json.asInt('type');
  }

  static InfoPromotionVideoModel toBean(dynamic json) =>
      InfoPromotionVideoModel.fromJson(json);
}
