/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:24:29
 * @LastEditTime: 2024-11-22 21:55:07
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /chigua_app/lib/src/model/user/user_info_model.dart
 */
import 'package:hive/hive.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../../common/utils/enum.dart';

@HiveType(typeId: 12)
class UserInfo extends HiveObject {
  String? account;
  int? adultGameFreeNum;
  int? aiNum;
  String? area;
  bool? attentionHe;
  String? bgImg;
  String? bgImgReview;
  int? bgImgStatus;
  bool? bindAccount;
  bool? blogger;
  int? bu;
  String? bust;
  String? cityName;
  String? expiredAIVip;
  String? expiredGold;
  String? expiredVip;
  int? favoritesNum;
  bool? forbiddenWord;
  String? freeVip;
  int? freeWatches;
  bool? gameVip;
  int? gender;
  int? goldWatchNum;
  String? imgDomain;
  String? inviteCode;
  int? inviteUserNum;
  int? level;
  int? likedNum;

////登陆状态 1-登陆中 2-已退出
  int? loginStatus;
  String? logo;
  String? mobile;
  String? nickName;
  int? noticeNotReadNum;
  String? personSign;
  int? playNum;
  String? proxyCode;
  int? proxyGrade;
  bool? recharge;
  String? token;
  int? ua;
  UserUpType? upType;
  int? userId;
  double? vipGoldVideoDis;
  int? vipType;
  int? watched;
  int? workNum;
  bool? isInterest;
  int? dynNum; //帖子数
  int? longVideoNum; //长视频数
  int? shortVideoNum; //短视频数
  int? infoNum; //资讯数
  int? modifyNum; //剩余修改次数
  int? giveGoldWatchNum; //观影券数量
  int? subscribesMonthNum; //订阅券数量-月
  int? subscribesQuarterNum; //订阅券数量-季
  int? subscribesYearNum; //订阅券数量-年
  int? meetTicketsNum; //约炮券数量
  bool? liveVip; //是否是直播vip
  int? worksScore;
  int? subscribeNum;
  int? subscribeWorkNum; //用户付费作品数
  bool? isAuthentication;
  bool? subscribeHe;
  int? freeGossipWatches;
  int? archiveNum;

  UserInfo({
    this.account,
    this.adultGameFreeNum,
    this.aiNum,
    this.area,
    this.attentionHe,
    this.bgImg,
    this.bgImgReview,
    this.bgImgStatus,
    this.bindAccount,
    this.blogger,
    this.bu,
    this.bust,
    this.cityName,
    this.expiredAIVip,
    this.expiredGold,
    this.expiredVip,
    this.favoritesNum,
    this.forbiddenWord,
    this.freeVip,
    this.freeWatches,
    this.gameVip,
    this.gender,
    this.goldWatchNum,
    this.imgDomain,
    this.inviteCode,
    this.inviteUserNum,
    this.level,
    this.likedNum,
    this.loginStatus,
    this.logo,
    this.mobile,
    this.nickName,
    this.noticeNotReadNum,
    this.personSign,
    this.playNum,
    this.proxyCode,
    this.proxyGrade,
    this.recharge,
    this.token,
    this.ua,
    this.upType,
    this.userId,
    this.vipGoldVideoDis,
    this.vipType,
    this.watched,
    this.workNum,
    this.isInterest,
    this.dynNum,
    this.longVideoNum,
    this.shortVideoNum,
    this.infoNum,
    this.worksScore,
    this.subscribeNum,
    this.subscribeWorkNum,
    this.isAuthentication,
    this.modifyNum,
    this.giveGoldWatchNum,
    this.subscribesMonthNum,
    this.subscribesQuarterNum,
    this.subscribesYearNum,
    this.meetTicketsNum,
    this.subscribeHe,
    this.liveVip,
    this.freeGossipWatches,
    this.archiveNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('account', this.account)
      ..put('adultGameFreeNum', this.adultGameFreeNum)
      ..put('aiNum', this.aiNum)
      ..put('area', this.area)
      ..put('attentionHe', this.attentionHe)
      ..put('bgImg', this.bgImg)
      ..put('bgImgReview', this.bgImgReview)
      ..put('bgImgStatus', this.bgImgStatus)
      ..put('bindAccount', this.bindAccount)
      ..put('blogger', this.blogger)
      ..put('bu', this.bu)
      ..put('bust', this.bust)
      ..put('cityName', this.cityName)
      ..put('expiredAIVip', this.expiredAIVip)
      ..put('expiredGold', this.expiredGold)
      ..put('expiredVip', this.expiredVip)
      ..put('favoritesNum', this.favoritesNum)
      ..put('forbiddenWord', this.forbiddenWord)
      ..put('freeVip', this.freeVip)
      ..put('freeWatches', this.freeWatches)
      ..put('gameVip', this.gameVip)
      ..put('gender', this.gender)
      ..put('goldWatchNum', this.goldWatchNum)
      ..put('imgDomain', this.imgDomain)
      ..put('inviteCode', this.inviteCode)
      ..put('inviteUserNum', this.inviteUserNum)
      ..put('level', this.level)
      ..put('likedNum', this.likedNum)
      ..put('loginStatus', this.loginStatus)
      ..put('logo', this.logo)
      ..put('mobile', this.mobile)
      ..put('nickName', this.nickName)
      ..put('noticeNotReadNum', this.noticeNotReadNum)
      ..put('personSign', this.personSign)
      ..put('playNum', this.playNum)
      ..put('proxyCode', this.proxyCode)
      ..put('proxyGrade', this.proxyGrade)
      ..put('recharge', this.recharge)
      ..put('token', this.token)
      ..put('ua', this.ua)
      ..put('upType', this.upType)
      ..put('userId', this.userId)
      ..put('vipGoldVideoDis', this.vipGoldVideoDis)
      ..put('vipType', this.vipType)
      ..put('watched', this.watched)
      ..put('workNum', this.workNum)
      ..put('isInterest', this.workNum)
      ..put('dynNum', this.dynNum)
      ..put('longVideoNum', this.longVideoNum)
      ..put('shortVideoNum', this.shortVideoNum)
      ..put('worksScore', this.worksScore)
      ..put('subscribeNum', this.subscribeNum)
      ..put('subscribeWorkNum', this.subscribeWorkNum)
      ..put('isAuthentication', this.isAuthentication)
      ..put('infoNum', this.infoNum)
      ..put('infoNum', this.infoNum)
      ..put('infoNum', this.modifyNum)
      ..put('giveGoldWatchNum', this.giveGoldWatchNum)
      ..put('subscribesMonthNum', this.subscribesMonthNum)
      ..put('subscribesQuarterNum', this.subscribesQuarterNum)
      ..put('subscribesYearNum', this.subscribesYearNum)
      ..put('meetTicketsNum', this.meetTicketsNum)
      ..put('subscribeHe', this.subscribeHe)
      ..put('liveVip', this.liveVip)
      ..put('archiveNum', this.archiveNum)
      ..put('freeGossipWatches', this.freeGossipWatches);
  }

  UserInfo.fromJson(Map<String, dynamic> json) {
    this.account = json.asString('account');
    this.adultGameFreeNum = json.asInt('adultGameFreeNum');
    this.aiNum = json.asInt('aiNum');
    this.area = json.asString('area');
    this.attentionHe = json.asBool('attentionHe');
    this.bgImg = json.asString('bgImg');
    this.bgImgReview = json.asString('bgImgReview');
    this.bgImgStatus = json.asInt('bgImgStatus');
    this.bindAccount = json.asBool('bindAccount');
    this.blogger = json.asBool('blogger');
    this.bu = json.asInt('bu');
    this.bust = json.asString('bust');
    this.cityName = json.asString('cityName');
    this.expiredAIVip = json.asString('expiredAIVip');
    this.expiredGold = json.asString('expiredGold');
    this.expiredVip = json.asString('expiredVip');
    this.favoritesNum = json.asInt('favoritesNum');
    this.forbiddenWord = json.asBool('forbiddenWord');
    this.freeVip = json.asString('freeVip');
    this.freeWatches = json.asInt('freeWatches');
    this.gameVip = json.asBool('gameVip');
    this.liveVip = json.asBool('liveVip');
    this.gender = json.asInt('gender');
    this.goldWatchNum = json.asInt('goldWatchNum');
    this.imgDomain = json.asString('imgDomain');
    this.inviteCode = json.asString('inviteCode');
    this.inviteUserNum = json.asInt('inviteUserNum');
    this.level = json.asInt('level');
    this.likedNum = json.asInt('likedNum');
    this.loginStatus = json.asInt('loginStatus');
    this.logo = json.asString('logo');
    this.mobile = json.asString('mobile');
    this.nickName = json.asString('nickName');
    this.noticeNotReadNum = json.asInt('noticeNotReadNum');
    this.personSign = json.asString('personSign');
    this.playNum = json.asInt('playNum');
    this.proxyCode = json.asString('proxyCode');
    this.proxyGrade = json.asInt('proxyGrade');
    this.recharge = json.asBool('recharge');
    this.token = json.asString('token');
    this.ua = json.asInt('ua');
    this.upType = json.asInt('upType');
    this.userId = json.asInt('userId');
    this.vipGoldVideoDis = json.asDouble('vipGoldVideoDis');
    this.vipType = json.asInt('vipType');
    this.watched = json.asInt('watched');
    this.workNum = json.asInt('workNum');
    this.isInterest = json.asBool('isInterest');
    this.dynNum = json.asInt('dynNum');
    this.longVideoNum = json.asInt('longVideoNum');
    this.shortVideoNum = json.asInt('shortVideoNum');
    this.infoNum = json.asInt('infoNum');
    this.worksScore = json.asInt('worksScore');
    this.subscribeNum = json.asInt('subscribeNum');
    this.subscribeWorkNum = json.asInt('subscribeWorkNum');
    this.isAuthentication = json.asBool('isAuthentication');
    this.modifyNum = json.asInt('modifyNum');
    this.giveGoldWatchNum = json.asInt('giveGoldWatchNum');
    this.subscribesMonthNum = json.asInt('subscribesMonthNum');
    this.subscribesQuarterNum = json.asInt('subscribesQuarterNum');
    this.subscribesYearNum = json.asInt('subscribesYearNum');
    this.meetTicketsNum = json.asInt('meetTicketsNum');
    this.subscribeHe = json.asBool('subscribeHe');
    this.freeGossipWatches = json.asInt('freeGossipWatches');
    this.archiveNum = json.asInt('archiveNum');
  }

  static UserInfo toBean(Map<String, dynamic> json) => UserInfo.fromJson(json);
}
