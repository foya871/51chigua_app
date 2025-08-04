import 'package:chigua_app/app/model/pay/recharge_pay_type_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class ZeroPurchaseModel {
  int? cardType;
  String? desc;
  int? goldNum;
  int? goodsId;
  String? image;
  String? name;
  double? price;
  List<RechargePayTypeModel>? types;

  ZeroPurchaseModel({
    this.cardType,
    this.desc,
    this.goldNum,
    this.goodsId,
    this.image,
    this.name,
    this.price,
    this.types,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('cardType', this.cardType)
      ..put('desc', this.desc)
      ..put('goldNum', this.goldNum)
      ..put('goodsId', this.goodsId)
      ..put('image', this.image)
      ..put('name', this.name)
      ..put('price', this.price)
      ..put('types', this.types?.map((v) => v.toJson()).toList());
  }

  ZeroPurchaseModel.fromJson(Map<String, dynamic> json) {
    this.cardType = json.asInt('cardType');
    this.desc = json.asString('desc');
    this.goldNum = json.asInt('goldNum');
    this.goodsId = json.asInt('goodsId');
    this.image = json.asString('image');
    this.name = json.asString('name');
    this.price = json.asDouble('price');
    this.types = json.asList<RechargePayTypeModel>('types',
        (v) => RechargePayTypeModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static ZeroPurchaseModel toBean(Map<String, dynamic> json) =>
      ZeroPurchaseModel.fromJson(json);
}
