import 'package:json2dart_safe/json2dart.dart';

class DiscoverTopicClassifyModel {
  int? fakeLikeNum;
  int? fakeWatchTimes;
  String? id;
  String? logo;
  String? name;
  int? postNum;

  DiscoverTopicClassifyModel({
    this.fakeLikeNum,
    this.fakeWatchTimes,
    this.id,
    this.logo,
    this.name,
    this.postNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('fakeLikeNum', this.fakeLikeNum)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('id', this.id)
      ..put('logo', this.logo)
      ..put('name', this.name)
      ..put('postNum', this.postNum);
  }

  DiscoverTopicClassifyModel.fromJson(Map<String, dynamic> json) {
    this.fakeLikeNum = json.asInt('fakeLikeNum');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.id = json.asString('id');
    this.logo = json.asString('logo');
    this.name = json.asString('name');
    this.postNum = json.asInt('postNum');
  }

  static DiscoverTopicClassifyModel toBean(Map<String, dynamic> json) =>
      DiscoverTopicClassifyModel.fromJson(json);
}
