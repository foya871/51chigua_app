import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/discover_video_classify_model/discover_video_classify_model.dart';
import 'package:chigua_app/app/model/discover_video_tag_model/discover_video_tag_model.dart';
import 'package:chigua_app/app/modules/discover/widgets/left_scroll_cell.dart';
import 'package:chigua_app/app/pages/discover/video_tag_detail.dart';
import 'package:chigua_app/app/services/user_service.dart';
import 'package:chigua_app/common/components/common_permission_toast.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../common/components/ad/ad_enum.dart';
import '../../../../common/components/ad_banner/ad_banner.dart';
import '../widgets/ad.dart';
import '../widgets/video_tag_cell.dart';
import '../widgets/video_tag_hot_icon.dart';

class DiscoverVideoView extends StatefulWidget {
  const DiscoverVideoView({super.key});

  @override
  State<DiscoverVideoView> createState() => _DiscoverVideoViewState();
}

class _DiscoverVideoViewState extends State<DiscoverVideoView> {
  List<DiscoverVideoClassifyModel> leftNavDataList = [];
  List<DiscoverVideoTagModel> rightChildDataList = [];

  late BuildContext _context;

  int selectedFlag = -1;

  @override
  void initState() {
    _initLeftNavDataList();
    super.initState();
  }

  void _initLeftNavDataList() async {
    List<DiscoverVideoClassifyModel> resp =
        await Api.fetchDiscoverVideoClassify();
    setState(() {
      leftNavDataList = resp;
      if (resp.isNotEmpty && selectedFlag == -1 && resp.length > 2) {
        _changeSelectedFlag(resp[1].classifyId ?? -1);
      }
    });
  }

  void _changeSelectedFlag(int flag) {
    if (selectedFlag == flag) {
      return;
    }
    setState(() {
      selectedFlag = flag;
      _initChildDataList();
    });
  }

  void _initChildDataList() async {
    if (selectedFlag == -1) {
      return;
    }
    List<DiscoverVideoTagModel> resp =
        await Api.fetchDiscoverVideoTagByClassifyId(selectedFlag);
    setState(() {
      rightChildDataList = resp;
    });
  }

  void _onTagItemTap(DiscoverVideoTagModel tag) {
    if (tag.onlyVip == true && Get.find<UserService>().isVIP == false) {
      permissionToast(Get.context!, desc: "此标签为永久及以上会员", info: "专属视频内容");
      return;
    }

    Navigator.push(
        _context,
        MaterialPageRoute(
            builder: (context) => DiscoverVideoTagDetail(tagsId: tag.tagsId!)));
  }

  Widget _buildLeftScrollNavItem(int index) {
    final nav = leftNavDataList[index];
    bool isSelected = selectedFlag == nav.classifyId;
    return GestureDetector(
      onTap: () => _changeSelectedFlag(nav.classifyId ?? -1),
      child: LeftScrollCell(
        key: Key(nav.classifyId.toString()),
        isSelected: isSelected,
        title: nav.classifyTitle ?? "",
      ),
    );
  }

  Widget _buildLeftScrollNav() {
    return SizedBox(
      width: 90.w,
      child: SingleChildScrollView(
        primary: false,
        child: Column(
          children: [
            for (int index = 0; index < leftNavDataList.length; index++)
              _buildLeftScrollNavItem(index),
          ],
        ),
      ),
    );
  }

  Widget _buildChildItem(int index) {
    final tag = rightChildDataList[index];
    List<Widget> children = [
      GestureDetector(
        onTap: () => _onTagItemTap(tag),
        child: VideoTagCell(title: tag.tagsTitle ?? ""),
      ),
    ];

    if (tag.hot == true) {
      children.add(Positioned(
        right: 0,
        top: 0,
        width: 14.w,
        height: 17.4.w,
        child: const VideoTagHotIcon(),
      ));
    }

    return Stack(
      children: children,
    );
  }

  Widget _buildMain() {
    return SingleChildScrollView(
      primary: false,
      padding: EdgeInsets.only(top: 10.w, bottom: 20.w),
      child: Wrap(
        spacing: 10.w,
        runSpacing: 12.w,
        alignment: WrapAlignment.start,
        children: [
          for (int index = 0; index < rightChildDataList.length; index++)
            _buildChildItem(index),
        ],
      ),
    );
  }

  Widget _buildExpandedContent() {
    return Expanded(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // const DiscoverAd(),
        Expanded(child: _buildMain()),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    _context = context;
    return Column(
      children: [
        const AdBanner(adress: AdApiType.TOP_BANNER).baseMarginHorizontal,
        10.verticalSpace,
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLeftScrollNav(),
              SizedBox(width: 14.w),
              _buildExpandedContent(),
              SizedBox(width: 14.w),
            ],
          ),
        )
      ],
    );
  }
}
