/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-28 16:12:45
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-05 20:57:24
 * @FilePath: /51chigua_app/lib/app/model/search/search_res_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';
import 'package:json2dart_safe/json2dart.dart';

import 'package:chigua_app/app/model/community/community_model.dart';

import 'package:chigua_app/app/model/video_base_model.dart';

class SearchResModel {
  String? domain;
  List<CommunityModel>? dynamicList;
  List<ChiguaBaseModel>? gossipList;
  List<VideoBaseModel>? videoList;

  SearchResModel({
    this.domain,
    this.dynamicList,
    this.gossipList,
    this.videoList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('domain', domain)
      ..put('dynamicList', dynamicList?.map((v) => v.toJson()).toList())
      ..put('gossipList', gossipList?.map((v) => v.toJson()).toList())
      ..put('videoList', videoList?.map((v) => v.toJson()).toList());
  }

  SearchResModel.fromJson(Map<String, dynamic> json) {
    domain = json.asString('domain');
    dynamicList = json.asList<CommunityModel>('dynamicList',
        (v) => CommunityModel.fromJson(Map<String, dynamic>.from(v)));
    gossipList = json.asList<ChiguaBaseModel>('gossipList',
        (v) => ChiguaBaseModel.fromJson(Map<String, dynamic>.from(v)));
    videoList = json.asList<VideoBaseModel>('videoList',
        (v) => VideoBaseModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static SearchResModel toBean(Map<String, dynamic> json) =>
      SearchResModel.fromJson(json);
}

class CdnRes {
  String? id;
  String? line;
  int? mark;

  CdnRes({
    this.id,
    this.line,
    this.mark,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('line', line)
      ..put('mark', mark);
  }

  CdnRes.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    line = json.asString('line');
    mark = json.asInt('mark');
  }

  static dynamic toBean(dynamic json) => CdnRes.fromJson(json);
}
