import 'package:json2dart_safe/json2dart.dart';

class DiscoverGossipClassifyModel {
  int? fakeFavorites;
  int? fakeWatchTimes;
  String? id;
  bool? isVip;
  String? name;

  DiscoverGossipClassifyModel({
    this.fakeFavorites,
    this.fakeWatchTimes,
    this.id,
    this.isVip,
    this.name,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('fakeFavorites', this.fakeFavorites)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('id', this.id)
      ..put('isVip', this.isVip)
      ..put('name', this.name);
  }

  DiscoverGossipClassifyModel.fromJson(Map<String, dynamic> json) {
    this.fakeFavorites = json.asInt('fakeFavorites');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.id = json.asString('id');
    this.isVip = json.asBool('isVip');
    this.name = json.asString('name');
  }

  static DiscoverGossipClassifyModel toBean(Map<String, dynamic> json) =>
      DiscoverGossipClassifyModel.fromJson(json);
}
