import 'package:chigua_app/app/model/play/cdn_model.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:chigua_app/app/model/chigua/chigua_baseModel.dart';

class ChiguaDetails {
  String? checkAt;
  List<String>? classify;
  List<Contents>? contents;
  String? coverImg;
  int? fakeWatchTimes;
  int? gossipId;
  int? hotFlag;
  bool? isFavorites;
  bool? isLike;
  String? logo;
  String? nickName;
  ChiguaBaseModel? recommendGossip;
  String? title;
  List<String>? topic;
  int? userId;
  int? commentNum;
  int? fakeLikes;
  int? freeGossipWatches;

  ChiguaDetails(
      {this.checkAt,
      this.classify,
      this.contents,
      this.coverImg,
      this.fakeWatchTimes,
      this.gossipId,
      this.hotFlag,
      this.isFavorites,
      this.isLike,
      this.logo,
      this.nickName,
      this.recommendGossip,
      this.title,
      this.topic,
      this.userId,
      this.commentNum,
      this.freeGossipWatches,
      this.fakeLikes});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('checkAt', this.checkAt)
      ..put('classify', this.classify)
      ..put('contents', this.contents?.map((v) => v.toJson()).toList())
      ..put('coverImg', this.coverImg)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('gossipId', this.gossipId)
      ..put('hotFlag', this.hotFlag)
      ..put('isFavorites', this.isFavorites)
      ..put('isLike', this.isLike)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('recommendGossip', this.recommendGossip?.toJson())
      ..put('title', this.title)
      ..put('topic', this.topic)
      ..put('userId', this.userId)
      ..put('commentNum', this.userId)
      ..put('fakeLikes', this.userId)
      ..put('freeGossipWatches', this.freeGossipWatches);
  }

  ChiguaDetails.fromJson(Map<String, dynamic> json) {
    this.checkAt = json.asString('checkAt');
    this.classify = json.asList<String>('classify', null);
    this.contents = json.asList<Contents>(
        'contents', (v) => Contents.fromJson(Map<String, dynamic>.from(v)));
    this.coverImg = json.asString('coverImg');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.gossipId = json.asInt('gossipId');
    this.hotFlag = json.asInt('hotFlag');
    this.isFavorites = json.asBool('isFavorites');
    this.isLike = json.asBool('isLike');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.recommendGossip = json.asBean('recommendGossip',
        (v) => ChiguaBaseModel.fromJson(Map<String, dynamic>.from(v)));
    this.title = json.asString('title');
    this.topic = json.asList<String>('topic', null);
    this.userId = json.asInt('userId');
    this.userId = json.asInt('commentNum');
    this.userId = json.asInt('fakeLikes');
    this.freeGossipWatches = json.asInt('freeGossipWatches');
  }

  static ChiguaDetails toBean(Map<String, dynamic> json) =>
      ChiguaDetails.fromJson(json);
}

class RelatedObj {
  int? targetId;
  String? title;

  RelatedObj({
    this.targetId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('targetId', this.targetId)
      ..put('title', this.title);
  }

  RelatedObj.fromJson(Map<String, dynamic> json) {
    this.targetId = json.asInt('targetId');
    this.title = json.asString('title');
  }
}

class Video {
  String? coverImg;
  int? height;
  String? id;
  int? playTime;
  String? resourceTitle;
  String? title;
  String? videoUrl;
  int? width;
  String? authKey;
  CdnRsp? cdnRes;

  Video(
      {this.coverImg,
      this.height,
      this.id,
      this.playTime,
      this.resourceTitle,
      this.title,
      this.videoUrl,
      this.width,
      this.authKey,
      this.cdnRes});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('coverImg', this.coverImg)
      ..put('height', this.height)
      ..put('id', this.id)
      ..put('playTime', this.playTime)
      ..put('resourceTitle', this.resourceTitle)
      ..put('title', this.title)
      ..put('videoUrl', this.videoUrl)
      ..put('authKey', this.authKey)
      ..put('width', this.width)
      ..put('cdnRes', this.cdnRes);
  }

  Video.fromJson(Map<String, dynamic> json) {
    this.coverImg = json.asString('coverImg');
    this.height = json.asInt('height');
    this.id = json.asString('id');
    this.playTime = json.asInt('playTime');
    this.resourceTitle = json.asString('resourceTitle');
    this.title = json.asString('title');
    this.videoUrl = json.asString('videoUrl');
    this.authKey = json.asString('authKey');

    this.width = json.asInt('width');
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
  }
}

class Contents {
  List<String>? images;
  RelatedObj? relatedObj;
  String? text;
  int? type;
  Video? video;

  Contents({
    this.images,
    this.relatedObj,
    this.text,
    this.type,
    this.video,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('images', this.images)
      ..put('relatedObj', this.relatedObj?.toJson())
      ..put('text', this.text)
      ..put('type', this.type)
      ..put('video', this.video?.toJson());
  }

  Contents.fromJson(Map<String, dynamic> json) {
    this.images = json.asList<String>('images', null);
    this.relatedObj = json.asBean(
        'relatedObj', (v) => RelatedObj.fromJson(Map<String, dynamic>.from(v)));
    this.text = json.asString('text');
    this.type = json.asInt('type');
    this.video = json.asBean(
        'video', (v) => Video.fromJson(Map<String, dynamic>.from(v)));
  }
}

class RecommendGossip {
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

  RecommendGossip({
    this.checkAt,
    this.classify,
    this.coverImg,
    this.fakeWatchTimes,
    this.gossipId,
    this.hotFlag,
    this.logo,
    this.nickName,
    this.title,
    this.userId,
  });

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
      ..put('userId', this.userId);
  }

  RecommendGossip.fromJson(Map<String, dynamic> json) {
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
  }
}
