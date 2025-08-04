import 'package:json2dart_safe/json2dart.dart';

class AdultGameModel {
  int? buyNum;
  String? cheatNum;
  int? cheatNumPrice;
  String? coverPicture;
  String? createdAt;
  String? downUrl;
  List<int>? gameCollectionIds;
  int? gameId;
  String? gameIntroduction;
  int? gameLastVersion;
  String? gameName;
  int? hostType;
  bool? isLock;
  bool? isLockCheatNum;
  String? pcDownUrl;
  int? priceGold;
  List<String>? publicityList;
  String? tag;
  int? vipPriceGold;
  int? vipType;

  AdultGameModel({
    this.buyNum,
    this.cheatNum,
    this.cheatNumPrice,
    this.coverPicture,
    this.createdAt,
    this.downUrl,
    this.gameCollectionIds,
    this.gameId,
    this.gameIntroduction,
    this.gameLastVersion,
    this.gameName,
    this.hostType,
    this.isLock,
    this.isLockCheatNum,
    this.pcDownUrl,
    this.priceGold,
    this.publicityList,
    this.tag,
    this.vipPriceGold,
    this.vipType,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('buyNum', this.buyNum)
      ..put('cheatNum', this.cheatNum)
      ..put('cheatNumPrice', this.cheatNumPrice)
      ..put('coverPicture', this.coverPicture)
      ..put('createdAt', this.createdAt)
      ..put('downUrl', this.downUrl)
      ..put('gameCollectionIds', this.gameCollectionIds)
      ..put('gameId', this.gameId)
      ..put('gameIntroduction', this.gameIntroduction)
      ..put('gameLastVersion', this.gameLastVersion)
      ..put('gameName', this.gameName)
      ..put('hostType', this.hostType)
      ..put('isLock', this.isLock)
      ..put('isLockCheatNum', this.isLockCheatNum)
      ..put('pcDownUrl', this.pcDownUrl)
      ..put('priceGold', this.priceGold)
      ..put('publicityList', this.publicityList)
      ..put('tag', this.tag)
      ..put('vipPriceGold', this.vipPriceGold)
      ..put('vipType', this.vipType);
  }

  AdultGameModel.fromJson(Map<String, dynamic> json) {
    this.buyNum = json.asInt('buyNum');
    this.cheatNum = json.asString('cheatNum');
    this.cheatNumPrice = json.asInt('cheatNumPrice');
    this.coverPicture = json.asString('coverPicture');
    this.createdAt = json.asString('createdAt');
    this.downUrl = json.asString('downUrl');
    this.gameCollectionIds = json.asList<int>('gameCollectionIds');
    this.gameId = json.asInt('gameId');
    this.gameIntroduction = json.asString('gameIntroduction');
    this.gameLastVersion = json.asInt('gameLastVersion');
    this.gameName = json.asString('gameName');
    this.hostType = json.asInt('hostType');
    this.isLock = json.asBool('isLock');
    this.isLockCheatNum = json.asBool('isLockCheatNum');
    this.pcDownUrl = json.asString('pcDownUrl');
    this.priceGold = json.asInt('priceGold');
    this.publicityList = json.asList<String>('publicityList');
    this.tag = json.asString('tag');
    this.vipPriceGold = json.asInt('vipPriceGold');
    this.vipType = json.asInt('vipType');
  }

  static AdultGameModel toBean(Map<String, dynamic> json) =>
      AdultGameModel.fromJson(json);
}
