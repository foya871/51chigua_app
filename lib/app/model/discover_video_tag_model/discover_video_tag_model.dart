import 'package:json2dart_safe/json2dart.dart';

class DiscoverVideoTagModel {
  bool? hot;
  int? sortNum;
  int? tagsId;
  String? tagsTitle;
  bool? onlyVip;

  DiscoverVideoTagModel({
    this.hot,
    this.sortNum,
    this.tagsId,
    this.tagsTitle,
    this.onlyVip,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('hot', this.hot)
      ..put('sortNum', this.sortNum)
      ..put('tagsId', this.tagsId)
      ..put('tagsTitle', this.tagsTitle)
      ..put('onlyVip', this.onlyVip);
  }

  DiscoverVideoTagModel.fromJson(Map<String, dynamic> json) {
    this.hot = json.asBool('hot');
    this.sortNum = json.asInt('sortNum');
    this.tagsId = json.asInt('tagsId');
    this.tagsTitle = json.asString('tagsTitle');
    this.onlyVip = json.asBool('onlyVip');
  }

  static DiscoverVideoTagModel toBean(Map<String, dynamic> json) =>
      DiscoverVideoTagModel.fromJson(json);
}
