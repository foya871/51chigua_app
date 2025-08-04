import 'package:json2dart_safe/json2dart.dart';

class DiscoverGossipDetailModel {
  int? fakeFavorites;
  int? fakeWatchTimes;
  String? id;
  bool? isFavorites;
  bool? isVip;
  String? name;

  DiscoverGossipDetailModel({
    this.fakeFavorites,
    this.fakeWatchTimes,
    this.id,
    this.isFavorites,
    this.isVip,
    this.name,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('fakeFavorites', this.fakeFavorites)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('id', this.id)
      ..put('isFavorites', this.isFavorites)
      ..put('isVip', this.isVip)
      ..put('name', this.name);
  }

  DiscoverGossipDetailModel.fromJson(Map<String, dynamic> json) {
    this.fakeFavorites = json.asInt('fakeFavorites');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.id = json.asString('id');
    this.isFavorites = json.asBool('isFavorites');
    this.isVip = json.asBool('isVip');
    this.name = json.asString('name');
  }

  static DiscoverGossipDetailModel toBean(Map<String, dynamic> json) =>
      DiscoverGossipDetailModel.fromJson(json);
}
