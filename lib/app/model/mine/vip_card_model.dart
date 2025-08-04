import 'package:chigua_app/app/model/pay/recharge_pay_type_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class VipCardModel {
  String? activityImg;
  int? cardId;
  String? cardName;
  int? cardType;
  String? desc;
  double? disPrice;
  String? expiredDate;
  int? expiredTime;
  bool? isActivity;
  bool? isDeduct;
  bool? isNewUserDeduct;
  double? price;
  List<RightsDesc>? rightsDesc;
  String? startDate;
  List<RechargePayTypeModel>? types;
  int? vipNumber;

  VipCardModel({
    this.activityImg,
    this.cardId,
    this.cardName,
    this.cardType,
    this.desc,
    this.disPrice,
    this.expiredDate,
    this.expiredTime,
    this.isActivity,
    this.isDeduct,
    this.isNewUserDeduct,
    this.price,
    this.rightsDesc,
    this.startDate,
    this.types,
    this.vipNumber,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('activityImg', this.activityImg)
      ..put('cardId', this.cardId)
      ..put('cardName', this.cardName)
      ..put('cardType', this.cardType)
      ..put('desc', this.desc)
      ..put('disPrice', this.disPrice)
      ..put('expiredDate', this.expiredDate)
      ..put('expiredTime', this.expiredTime)
      ..put('isActivity', this.isActivity)
      ..put('isDeduct', this.isDeduct)
      ..put('isNewUserDeduct', this.isNewUserDeduct)
      ..put('price', this.price)
      ..put('rightsDesc', this.rightsDesc?.map((v) => v.toJson()).toList())
      ..put('startDate', this.startDate)
      ..put('types', this.types?.map((v) => v.toJson()).toList())
      ..put('vipNumber', this.vipNumber);
  }

  VipCardModel.fromJson(Map<String, dynamic> json) {
    this.activityImg = json.asString('activityImg');
    this.cardId = json.asInt('cardId');
    this.cardName = json.asString('cardName');
    this.cardType = json.asInt('cardType');
    this.desc = json.asString('desc');
    this.disPrice = json.asDouble('disPrice');
    this.expiredDate = json.asString('expiredDate');
    this.expiredTime = json.asInt('expiredTime');
    this.isActivity = json.asBool('isActivity');
    this.isDeduct = json.asBool('isDeduct');
    this.isNewUserDeduct = json.asBool('isNewUserDeduct');
    this.price = json.asDouble('price');
    this.rightsDesc = json.asList<RightsDesc>(
        'rightsDesc', (v) => RightsDesc.fromJson(Map<String, dynamic>.from(v)));
    this.startDate = json.asString('startDate');
    this.types = json.asList<RechargePayTypeModel>('types',
        (v) => RechargePayTypeModel.fromJson(Map<String, dynamic>.from(v)));
    this.vipNumber = json.asInt('vipNumber');
  }

  static VipCardModel toBean(Map<String, dynamic> json) =>
      VipCardModel.fromJson(json);
}

class RightsDesc {
  String? desc;
  String? title;

  RightsDesc({
    this.desc,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('desc', this.desc)
      ..put('title', this.title);
  }

  RightsDesc.fromJson(Map<String, dynamic> json) {
    this.desc = json.asString('desc');
    this.title = json.asString('title');
  }
}
