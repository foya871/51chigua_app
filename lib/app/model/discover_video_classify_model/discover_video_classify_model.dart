import 'package:json2dart_safe/json2dart.dart';

class DiscoverVideoClassifyModel {
  int? classifyId;
  String? classifyTitle;

  DiscoverVideoClassifyModel({
    this.classifyId,
    this.classifyTitle,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classifyId', this.classifyId)
      ..put('classifyTitle', this.classifyTitle);
  }

  DiscoverVideoClassifyModel.fromJson(Map<String, dynamic> json) {
    this.classifyId = json.asInt('classifyId');
    this.classifyTitle = json.asString('classifyTitle');
  }

  static DiscoverVideoClassifyModel toBean(Map<String, dynamic> json) =>
      DiscoverVideoClassifyModel.fromJson(json);
}
