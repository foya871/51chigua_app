import '../../../../../common/components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../../common/components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../model/classify/classify_models.dart';

abstract class ShiPinTabBaseController<E>
    extends BaseRefreshSimpleController<E> {
  final ClassifyModel classify;

  ShiPinTabBaseController(this.classify);
}

abstract class ShiPinTabShareTabController
    extends BaseRefreshShareTabController {
  final ClassifyModel classify;

  ShiPinTabShareTabController(this.classify) : super(enableJump: false);
}
