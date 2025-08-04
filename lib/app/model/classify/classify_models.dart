import 'package:json2dart_safe/json2dart.dart';

import '../../../common/utils/enum.dart';

/// tab分类
class ClassifyModel {
  final int classifyId;
  final String classifyTitle;
  final ShiPinClassifyType type;

  ClassifyModel.fromJson(Map<String, dynamic> json)
      : classifyId = json.asInt('classifyId'),
        classifyTitle = json.asString('classifyTitle'),
        type = json.asInt('type', ShiPinClassifyTypeEnum.none);
}
