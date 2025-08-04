import 'package:json2dart_safe/json2dart.dart';

import 'video_base_model.dart';

// 频道
class StationModel {
  final int showNum;
  final int stationId;
  final String stationName;
  final List<VideoBaseModel> videoList;

  StationModel.empty() : this.fromJson({});

  bool get isEmpty => stationId == 0;

  StationModel.fromJson(Map<String, dynamic> json)
      : showNum = json.asInt('showNum'),
        stationId = json.asInt('stationId'),
        stationName = json.asString('stationName'),
        videoList =
            json.asList<VideoBaseModel>('videoList', VideoBaseModel.toBean) ??
                [];

  static dynamic toBean(dynamic json) => StationModel.fromJson(json);
}
