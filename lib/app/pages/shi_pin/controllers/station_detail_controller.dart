import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/station_model.dart';
import 'package:chigua_app/app/model/video_base_model.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:chigua_app/common/utils/utils.dart';
import 'package:get/get.dart';

const _useObs = true;
const _pageSize = 60;

class StationDetailController
    extends BaseRefreshSimpleController<VideoBaseModel> {
  late StationModel station;

  @override
  bool get useObs => _useObs;
  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchStationMore(
      stationId: station.stationId,
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  void onInit() {
    station = Utils.asType<StationModel>(Get.arguments['station'])!;
    super.onInit();
  }
}
