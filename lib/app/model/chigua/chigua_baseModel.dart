/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 10:12:42
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-06 15:20:52
 * @FilePath: /51chigua_app/lib/app/model/chigua/chigua_baseModel.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class ChiguaBaseModel {
  String? checkAt;
  List<String>? classify;
  String? coverImg;
  int? fakeWatchTimes;
  int? gossipId;
  int? hotFlag;
  String? logo;
  String? nickName;
  String? title;
  int? userId;
  int? commentNum;

  ChiguaBaseModel(
      {this.checkAt,
      this.classify,
      this.coverImg,
      this.fakeWatchTimes,
      this.gossipId,
      this.hotFlag,
      this.logo,
      this.nickName,
      this.title,
      this.userId,
      this.commentNum});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('checkAt', this.checkAt)
      ..put('classify', this.classify)
      ..put('coverImg', this.coverImg)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('gossipId', this.gossipId)
      ..put('hotFlag', this.hotFlag)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('title', this.title)
      ..put('userId', this.userId)
      ..put('commentNum', this.commentNum);
  }

  ChiguaBaseModel.fromJson(Map<String, dynamic> json) {
    this.checkAt = json.asString('checkAt');
    this.classify = json.asList<String>('classify', null);
    this.coverImg = json.asString('coverImg');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.gossipId = json.asInt('gossipId');
    this.hotFlag = json.asInt('hotFlag');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.title = json.asString('title');
    this.userId = json.asInt('userId');
    this.commentNum = json.asInt('commentNum');
  }

  static ChiguaBaseModel toBean(Map<String, dynamic> json) =>
      ChiguaBaseModel.fromJson(json);
}

class ChiguaBaseModelWithIndex {
  final ChiguaBaseModel model;
  final int index;

  ChiguaBaseModelWithIndex(this.model, {required this.index});

  static List<ChiguaBaseModelWithIndex> fromList(List<ChiguaBaseModel> models,
      {int offset = 0}) {
    return List.generate(
      models.length,
      (i) => ChiguaBaseModelWithIndex(models[i], index: i + offset),
    );
  }
}
