import 'package:get/get.dart';

import '../../../../common/components/base_refresh/base_refresh_simple_controller.dart';
import '../../../api/api.dart';
import '../../../model/video_base_model.dart';
import '../../../services/user_service.dart';

const _pageSize = 20;
const _useObs = true;

class MianFeiKanPianPageController
    extends BaseRefreshSimpleController<VideoBaseModel> {
  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    Get.find<UserService>().updateAll();
    return Api.fetchFreeVideos(page: page, pageSize: _pageSize);
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
