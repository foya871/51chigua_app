import 'package:json2dart_safe/json2dart.dart';

class DiscoverVideoTagInfoModel {
  int? fakeFavorites;
  int? fakeWatchTimes;
  bool? hot;
  bool? isFavorite;
  bool? onlyVip;
  int? tagsId;
  String? tagsTitle;

  DiscoverVideoTagInfoModel({
    this.fakeFavorites,
    this.fakeWatchTimes,
    this.hot,
    this.isFavorite,
    this.onlyVip,
    this.tagsId,
    this.tagsTitle,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('fakeFavorites', this.fakeFavorites)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('hot', this.hot)
      ..put('isFavorite', this.isFavorite)
      ..put('onlyVip', this.onlyVip)
      ..put('tagsId', this.tagsId)
      ..put('tagsTitle', this.tagsTitle);
  }

  DiscoverVideoTagInfoModel.fromJson(Map<String, dynamic> json) {
    this.fakeFavorites = json.asInt('fakeFavorites');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.hot = json.asBool('hot');
    this.isFavorite = json.asBool('isFavorite');
    this.onlyVip = json.asBool('onlyVip');
    this.tagsId = json.asInt('tagsId');
    this.tagsTitle = json.asString('tagsTitle');
  }

  static DiscoverVideoTagInfoModel toBean(Map<String, dynamic> json) =>
      DiscoverVideoTagInfoModel.fromJson(json);
}
