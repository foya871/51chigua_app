/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 19:43:42
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-05 19:43:46
 * @FilePath: /51chigua_app/lib/app/model/chigua/hot_search_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class HotSearchModel {
  int? classifyId;
  String? createdAt;
  String? globalWords;
  String? id;
  int? jumpUrl;
  int? sortNum;
  int? type;
  String? updatedAt;

  HotSearchModel({
    this.classifyId,
    this.createdAt,
    this.globalWords,
    this.id,
    this.jumpUrl,
    this.sortNum,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classifyId', this.classifyId)
      ..put('createdAt', this.createdAt)
      ..put('globalWords', this.globalWords)
      ..put('id', this.id)
      ..put('jumpUrl', this.jumpUrl)
      ..put('sortNum', this.sortNum)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt);
  }

  HotSearchModel.fromJson(Map<String, dynamic> json) {
    this.classifyId = json.asInt('classifyId');
    this.createdAt = json.asString('createdAt');
    this.globalWords = json.asString('globalWords');
    this.id = json.asString('id');
    this.jumpUrl = json.asInt('jumpUrl');
    this.sortNum = json.asInt('sortNum');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt');
  }

  static HotSearchModel toBean(Map<String, dynamic> json) =>
      HotSearchModel.fromJson(json);
}
