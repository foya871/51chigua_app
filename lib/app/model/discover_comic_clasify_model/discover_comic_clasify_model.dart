import 'package:json2dart_safe/json2dart.dart';

class DiscoverComicClasifyModel {
  int? classId;
  String? createdAt;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? id;
  String? logo;
  int? realLikes;
  int? realWatchTimes;
  int? sortNum;
  int? status;
  String? title;
  String? updatedAt;

  DiscoverComicClasifyModel({
    this.classId,
    this.createdAt,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.id,
    this.logo,
    this.realLikes,
    this.realWatchTimes,
    this.sortNum,
    this.status,
    this.title,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('createdAt', this.createdAt)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('id', this.id)
      ..put('logo', this.logo)
      ..put('realLikes', this.realLikes)
      ..put('realWatchTimes', this.realWatchTimes)
      ..put('sortNum', this.sortNum)
      ..put('status', this.status)
      ..put('title', this.title)
      ..put('updatedAt', this.updatedAt);
  }

  DiscoverComicClasifyModel.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.createdAt = json.asString('createdAt');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.id = json.asString('id');
    this.logo = json.asString('logo');
    this.realLikes = json.asInt('realLikes');
    this.realWatchTimes = json.asInt('realWatchTimes');
    this.sortNum = json.asInt('sortNum');
    this.status = json.asInt('status');
    this.title = json.asString('title');
    this.updatedAt = json.asString('updatedAt');
  }

  static DiscoverComicClasifyModel toBean(Map<String, dynamic> json) =>
      DiscoverComicClasifyModel.fromJson(json);
}
