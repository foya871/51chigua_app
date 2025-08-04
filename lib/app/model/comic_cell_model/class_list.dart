import 'package:json2dart_safe/json2dart.dart';

class ClassList {
  int? classId;
  String? className;

  ClassList({
    this.classId,
    this.className,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('className', this.className);
  }

  ClassList.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.className = json.asString('className');
  }

  static ClassList toBean(Map<String, dynamic> json) =>
      ClassList.fromJson(json);
}
