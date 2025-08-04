import 'package:chigua_app/app/model/tag/tags_model.dart';
import 'package:json2dart_safe/json2dart.dart';
import '../../../env/environment_service.dart';
import '../../../common/utils/enum.dart';
import '../../../common/utils/extension.dart';
import '../video_tag_model.dart';
import 'cdn_model.dart';
import '../axis_cover.dart';

class VideoDetail extends AxisCover {
  bool? attention;
  String? authKey;
  int? bu;
  bool? canWatch;
  String? checkSum;
  int? collectionId;
  String? collectionName;
  int? commentNum;
  List<String>? coverImg;
  String? createdAt;
  int? fakeFavorites;
  int? fakeLikes;
  int? fakeShareNum;
  int? fakeWatchNum;
  bool? favorite;
  int? height;
  bool? like;
  String? logo;
  String? nickName;
  int? playTime;
  double? price;
//不能关于原因 1-无次数 2-需要付费 3-需要vip 4-无粉丝团门票
  VideoReasonTypeEnum? reasonType;
  int? size;
  String? title;
  int? userId;
  List<String>? verticalImg;
  int? videoId;
//视频类型：0-普通视频 1-VIP视频 2-付费视频
  VideoTypeEnum? videoType;
  String? videoUrl;
  int? width;
  int? workNum;
  List<VideoTagModel>? tags;
  CdnRsp? cdnRes;
  int? mark;
  List<int>? videoSerialIds;
  int? contentId;
  Uri get authPlayUrl => Uri.parse(
      '${Environment.kbaseAPI}m3u8/decode/authPath?path=${videoUrl ?? ''}&auth_key=${authKey ?? ''}&id=${cdnRes?.id ?? ''}');

  @override
  String get vCover => verticalImg?.firstOrNull ?? '';
  @override
  String get hCover => coverImg?.firstOrNull ?? '';
  String get priceText => price?.toStringAsShort() ?? '';
  VideoDetail(
      {contentId,
      attention,
      authKey,
      bu,
      mark,
      canWatch,
      checkSum,
      collectionId,
      collectionName,
      commentNum,
      coverImg,
      createdAt,
      fakeFavorites,
      fakeLikes,
      fakeShareNum,
      fakeWatchNum,
      favorite,
      height,
      like,
      logo,
      nickName,
      playTime,
      price,
      reasonType,
      videoSerialIds,
      size,
      title,
      userId,
      verticalImg,
      videoId,
      videoType,
      videoUrl,
      width,
      workNum,
      tags,
      cdnRes});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('contentId', contentId)
      ..put('attention', attention)
      ..put('authKey', authKey)
      ..put('bu', bu)
      ..put('mark', mark)
      ..put('canWatch', canWatch)
      ..put('checkSum', checkSum)
      ..put('collectionId', collectionId)
      ..put('collectionName', collectionName)
      ..put('commentNum', commentNum)
      ..put('coverImg', coverImg)
      ..put('createdAt', createdAt)
      ..put('fakeFavorites', fakeFavorites)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeShareNum', fakeShareNum)
      ..put('fakeWatchNum', fakeWatchNum)
      ..put('favorite', favorite)
      ..put('height', height)
      ..put('like', like)
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('playTime', playTime)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('videoSerialIds', videoSerialIds)
      ..put('size', size)
      ..put('title', title)
      ..put('userId', userId)
      ..put('verticalImg', verticalImg)
      ..put('videoId', videoId)
      ..put('videoType', videoType)
      ..put('videoUrl', videoUrl)
      ..put('width', width)
      ..put('workNum', workNum)
      ..put('cdnRes', cdnRes)
      ..put('tags', tags);
  }

  VideoDetail.fromJson(Map<String, dynamic> json) {
    tags = json.asList('tags',
            (v) => VideoTagModel.fromJson(Map<String, dynamic>.from(v))) ??
        [];
    attention = json.asBool('attention');
    authKey = json.asString('authKey');
    bu = json.asInt('bu');
    contentId = json.asInt('contentId');
    mark = json.asInt('mark');
    canWatch = json.asBool('canWatch');
    checkSum = json.asString('checkSum');
    collectionId = json.asInt('collectionId');
    collectionName = json.asString('collectionName');
    commentNum = json.asInt('commentNum');
    coverImg = json.asList<String>('coverImg');
    createdAt = json.asString('createdAt');
    fakeFavorites = json.asInt('fakeFavorites');
    fakeLikes = json.asInt('fakeLikes');
    fakeShareNum = json.asInt('fakeShareNum');
    fakeWatchNum = json.asInt('fakeWatchNum');
    favorite = json.asBool('favorite');
    height = json.asInt('height');
    like = json.asBool('like');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    playTime = json.asInt('playTime');
    price = json.asDouble('price');
    reasonType = json.asInt('reasonType');
    videoSerialIds = json.asList('videoSerialIds');
    size = json.asInt('size');
    title = json.asString('title');
    userId = json.asInt('userId');
    verticalImg = json.asList<String>('verticalImg', null);
    videoId = json.asInt('videoId');
    videoType = json.asInt('videoType');
    videoUrl = json.asString('videoUrl');
    width = json.asInt('width');
    workNum = json.asInt('workNum');
    cdnRes = json.asBean(
        "cdnRes", (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
  }

  static dynamic toBean(Map json) =>
      VideoDetail.fromJson(Map<String, dynamic>.from(json));
}
