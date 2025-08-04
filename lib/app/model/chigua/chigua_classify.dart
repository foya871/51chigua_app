/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-05 09:46:03
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-05 09:46:42
 * @FilePath: /51chigua_app/lib/app/model/chigua/chigua_classify.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class ChiguaClassify {
  int? fakeFavorites;
  int? fakeWatchTimes;
  String? id;
  bool? isVip;
  String? name;

  ChiguaClassify({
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

  ChiguaClassify.fromJson(Map<String, dynamic> json) {
    this.fakeFavorites = json.asInt('fakeFavorites');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.id = json.asString('id');
    this.isVip = json.asBool('isVip');
    this.name = json.asString('name');
  }

  static ChiguaClassify toBean(Map<String, dynamic> json) =>
      ChiguaClassify.fromJson(json);
}
