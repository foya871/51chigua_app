import 'package:json2dart_safe/json2dart.dart';

class ComicChapterDetailModel {
  bool? canWatch;
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  String? createdAt;
  String? domain;
  List<String>? imgList;
  String? info;
  int? payType;
  int? reasonType;
  String? updatedAt;
  int? userId;

  ComicChapterDetailModel({
    this.canWatch,
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.imgList,
    this.info,
    this.payType,
    this.reasonType,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('canWatch', this.canWatch)
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('chapterTitle', this.chapterTitle)
      ..put('comicsId', this.comicsId)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('imgList', this.imgList)
      ..put('info', this.info)
      ..put('payType', this.payType)
      ..put('reasonType', this.reasonType)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  ComicChapterDetailModel.fromJson(Map<String, dynamic> json) {
    this.canWatch = json.asBool('canWatch');
    this.chapterId = json.asInt('chapterId');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
    this.comicsId = json.asInt('comicsId');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.domain = json.asString('domain');
    this.imgList = json.asList<String>('imgList');
    this.info = json.asString('info');
    this.payType = json.asInt('payType');
    this.reasonType = json.asInt('reasonType');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static ComicChapterDetailModel toBean(Map<String, dynamic> json) =>
      ComicChapterDetailModel.fromJson(json);
}
