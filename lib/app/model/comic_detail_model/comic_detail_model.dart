import 'package:json2dart_safe/json2dart.dart';

import 'chapter_list.dart';
import 'class_list.dart';
import 'station_list.dart';
import 'tag_list.dart';

class ComicDetailModel {
  String? authorName;
  String? backImg;
  List<ChapterList>? chapterList;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  bool? isLike;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  int? payType;
  bool? purRecord;
  List<StationList>? stationList;
  List<TagList>? tagList;
  String? updatedAt;
  int? userId;

  ComicDetailModel({
    this.authorName,
    this.backImg,
    this.chapterList,
    this.chapterNewNum,
    this.classList,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isEnd,
    this.isLike,
    this.lastReadChapterId,
    this.logo,
    this.nickName,
    this.payType,
    this.purRecord,
    this.stationList,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  ComicDetailModel copyWith({
    String? authorName,
    String? backImg,
    List<ChapterList>? chapterList,
    int? chapterNewNum,
    List<ClassList>? classList,
    int? comicsId,
    String? comicsTitle,
    String? coverImg,
    String? createdAt,
    String? domain,
    int? fakeLikes,
    int? fakeWatchTimes,
    String? info,
    bool? isEnd,
    bool? isLike,
    int? lastReadChapterId,
    String? logo,
    String? nickName,
    int? payType,
    bool? purRecord,
    List<StationList>? stationList,
    List<TagList>? tagList,
    String? updatedAt,
    int? userId,
  }) {
    return ComicDetailModel(
      authorName: authorName ?? this.authorName,
      backImg: backImg ?? this.backImg,
      chapterList: chapterList ?? this.chapterList,
      chapterNewNum: chapterNewNum ?? this.chapterNewNum,
      classList: classList ?? this.classList,
      comicsId: comicsId ?? this.comicsId,
      comicsTitle: comicsTitle ?? this.comicsTitle,
      coverImg: coverImg ?? this.coverImg,
      createdAt: createdAt ?? this.createdAt,
      domain: domain ?? this.domain,
      fakeLikes: fakeLikes ?? this.fakeLikes,
      fakeWatchTimes: fakeWatchTimes ?? this.fakeWatchTimes,
      info: info ?? this.info,
      isEnd: isEnd ?? this.isEnd,
      isLike: isLike ?? this.isLike,
      lastReadChapterId: lastReadChapterId ?? this.lastReadChapterId,
      logo: logo ?? this.logo,
      nickName: nickName ?? this.nickName,
      payType: payType ?? this.payType,
      purRecord: purRecord ?? this.purRecord,
      stationList: stationList ?? this.stationList,
      tagList: tagList ?? this.tagList,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
    );
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('authorName', this.authorName)
      ..put('backImg', this.backImg)
      ..put('chapterList', this.chapterList?.map((e) => e.toJson()).toList())
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('classList', this.classList?.map((e) => e.toJson()).toList())
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isEnd', this.isEnd)
      ..put('isLike', this.isLike)
      ..put('lastReadChapterId', this.lastReadChapterId)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('payType', this.payType)
      ..put('purRecord', this.purRecord)
      ..put('stationList', this.stationList?.map((e) => e.toJson()).toList())
      ..put('tagList', this.tagList?.map((e) => e.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  ComicDetailModel.fromJson(Map<String, dynamic> json) {
    this.authorName = json.asString('authorName');
    this.backImg = json.asString('backImg');
    this.chapterList = json.asList<ChapterList>('chapterList',
        (item) => ChapterList.fromJson(Map<String, dynamic>.from(item)));
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.classList = json.asList<ClassList>('classList',
        (item) => ClassList.fromJson(Map<String, dynamic>.from(item)));
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.domain = json.asString('domain');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isEnd = json.asBool('isEnd');
    this.isLike = json.asBool('isLike');
    this.lastReadChapterId = json.asInt('lastReadChapterId');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.payType = json.asInt('payType');
    this.purRecord = json.asBool('purRecord');
    this.stationList = json.asList<StationList>('stationList',
        (item) => StationList.fromJson(Map<String, dynamic>.from(item)));
    this.tagList = json.asList<TagList>(
        'tagList', (item) => TagList.fromJson(Map<String, dynamic>.from(item)));
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static ComicDetailModel toBean(Map<String, dynamic> json) =>
      ComicDetailModel.fromJson(json);
}
