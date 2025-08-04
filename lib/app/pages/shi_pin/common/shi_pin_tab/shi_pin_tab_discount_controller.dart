import 'package:get/get.dart';

import '../../../../api/api.dart';
import '../../../../model/discount/discount_models.dart';
import 'shi_pin_tab_base_controller.dart';

const _useObs = true;

class ShiPinTabDiscountController
    extends ShiPinTabBaseController<GetDiscountModel> {
  ShiPinTabDiscountController(super.classify);

  final showHelp = false.obs;

  GetDiscountModel? get model => data.firstOrNull;
  @override
  bool get useObs => _useObs;

  @override
  Future<List<GetDiscountModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final discount = await Api.fetchDiscountVideos();
    if (discount != null) {
      return [discount];
    }
    return null;
  }

  @override
  bool noMoreChecker(List resp) => true;

  void onTapHelp() => showHelp.value = !showHelp.value;
}
