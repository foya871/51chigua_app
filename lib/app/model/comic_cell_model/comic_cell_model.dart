import 'package:json2dart_safe/json2dart.dart';

import 'class_list.dart';

class ComicCellModel {
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? createdAt;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  int? payType;

  ComicCellModel({
    this.chapterNewNum,
    this.classList,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isEnd,
    this.payType,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('classList', this.classList?.map((e) => e.toJson()).toList())
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isEnd', this.isEnd)
      ..put('payType', this.payType);
  }

  ComicCellModel.fromJson(Map<String, dynamic> json) {
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.classList = json.asList<ClassList>('classList',
        (item) => ClassList.fromJson(Map<String, dynamic>.from(item)));
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isEnd = json.asBool('isEnd');
    this.payType = json.asInt('payType');
  }

  static ComicCellModel toBean(Map<String, dynamic> json) =>
      ComicCellModel.fromJson(json);
}
