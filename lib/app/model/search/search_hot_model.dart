/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 10:30:04
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-05 10:31:50
 * @FilePath: /51chigua_app/lib/app/model/search/search_hot_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class SearHotModel {
  String? coverImg;
  String? createdAt;
  String? hotTitle;
  int? hotValue;
  String? id;
  int? mark;
  int? realHotValue;
  int? sortNum;
  String? updatedAt;

  SearHotModel({
    this.coverImg,
    this.createdAt,
    this.hotTitle,
    this.hotValue,
    this.id,
    this.mark,
    this.realHotValue,
    this.sortNum,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('hotTitle', this.hotTitle)
      ..put('hotValue', this.hotValue)
      ..put('id', this.id)
      ..put('mark', this.mark)
      ..put('realHotValue', this.realHotValue)
      ..put('sortNum', this.sortNum)
      ..put('updatedAt', this.updatedAt);
  }

  SearHotModel.fromJson(Map<String, dynamic> json) {
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.hotTitle = json.asString('hotTitle');
    this.hotValue = json.asInt('hotValue');
    this.id = json.asString('id');
    this.mark = json.asInt('mark');
    this.realHotValue = json.asInt('realHotValue');
    this.sortNum = json.asInt('sortNum');
    this.updatedAt = json.asString('updatedAt');
  }

  static SearHotModel toBean(Map<String, dynamic> json) =>
      SearHotModel.fromJson(json);
}
