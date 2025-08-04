import 'package:json2dart_safe/json2dart.dart';

class AdultGameCollectionModel {
  int? fakeWatchTimes;
  int? fakeBuyNum;
  int? gameCollectionId;
  String? gameCollectionName;

  AdultGameCollectionModel({
    this.fakeWatchTimes,
    this.fakeBuyNum,
    this.gameCollectionId,
    this.gameCollectionName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('fakeBuyNum', this.fakeBuyNum)
      ..put('gameCollectionId', this.gameCollectionId)
      ..put('gameCollectionName', this.gameCollectionName);
  }

  AdultGameCollectionModel.fromJson(Map<String, dynamic> json) {
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.fakeBuyNum = json.asInt('fakeBuyNum');
    this.gameCollectionId = json.asInt('gameCollectionId');
    this.gameCollectionName = json.asString('gameCollectionName');
  }

  static AdultGameCollectionModel toBean(Map<String, dynamic> json) =>
      AdultGameCollectionModel.fromJson(json);
}
