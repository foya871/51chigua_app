import '../../../../api/api.dart';
import '../../../../model/video_base_model.dart';
import 'shi_pin_tab_base_controller.dart';

const _pageSize = 60;
const _useObs = true;

class ShiPinTabVideosLatestController
    extends ShiPinTabBaseController<VideoBaseModel> {
  ShiPinTabVideosLatestController(super.classify);

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchClassifyVideos(
      classifyId: classify.classifyId,
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
