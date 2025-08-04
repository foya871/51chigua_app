import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/sys_partner_cell_model/sys_partner_cell_model.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/utils/ad_jump.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/common/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/components/ad/ad_utils.dart';
import '../../../common/http/api_service.dart';
import '../../../common/utils/color.dart';
import '../../model/sys_partner_classify/new_station_model.dart';

class SysPartnerModule extends StatefulWidget {
  const SysPartnerModule({super.key});

  @override
  State<SysPartnerModule> createState() => _SysPartnerModuleState();
}

class _SysPartnerModuleState extends State<SysPartnerModule> {
  final List<NewStationModel> classifyList = [];
  String businessLink = "";

  @override
  void initState() {
    super.initState();
    _getSysPartnerClassify();
    _initBusinessLink();
  }

  void _initBusinessLink() async {
    try {
      final result = await Api.getOfficialCommunity();
      if (result.isNotEmpty) {
        final tg = result.firstWhere((e) => e.groupType == 1);
        if (tg.link != null) {
          businessLink = tg.link!;
          setState(() {});
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> _getSysPartnerClassify() async {
    try {
      final result = await httpInstance.get(
          url: "all/ad/station/list", complete: NewStationModel.fromJson);
      if (result != null) {
        classifyList
          ..clear()
          ..addAll(result);
        setState(() {});
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: classifyList.isNotEmpty
          ? DefaultTabController(
              length: classifyList.length,
              child: NestedScrollView(
                floatHeaderSlivers: true,
                headerSliverBuilder: (context, innerBoxScrolled) {
                  return [
                    SliverAppBar(
                      titleSpacing: 0,
                      centerTitle: false,
                      title: TabBar(
                        // labelPadding: EdgeInsets.zero,
                        tabAlignment: TabAlignment.start,
                        isScrollable: true,
                        dividerHeight: 0,
                        dividerColor: Colors.transparent,
                        // indicatorSize: TabBarIndicatorSize.label,
                        indicatorPadding: EdgeInsets.only(
                            left: 12.w, right: 12.w, top: 40.w, bottom: 2.w),
                        indicator: BoxDecoration(
                          color: COLOR.themeSelectedColor,
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        unselectedLabelStyle: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xff666666),
                          fontWeight: FontWeight.w600,
                        ),
                        labelStyle: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff333333),
                        ),
                        labelPadding: EdgeInsets.only(left: 12.w, right: 12.w),
                        tabs: classifyList
                            .map((e) => Tab(text: e.stationName))
                            .toList(),
                      ),
                      actions: [
                        SizedBox(width: 8.w),
                        if (businessLink.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              jumpExternalAddress(businessLink, null);
                            },
                            child: Image.asset(
                              "assets/common/business.png",
                              width: 108.w,
                            ),
                          ),
                        SizedBox(width: 16.w),
                      ],
                      pinned: true,
                      floating: true,
                    )
                  ];
                },
                body: TabBarView(
                  children: classifyList
                      .map((e) => _SysPartnerList(
                              key: ValueKey(e.stationId), classify: e)
                          .keepAlive)
                      .toList(),
                ),
              ))
          : const SizedBox(),
    );
  }
}

class _SysPartnerList extends StatefulWidget {
  const _SysPartnerList({super.key, required this.classify});

  final NewStationModel classify;

  @override
  State<_SysPartnerList> createState() => _SysPartnerListState();
}

class _SysPartnerListState extends State<_SysPartnerList> {
  List<AdInfoModel> _list = [];

  @override
  void initState() {
    super.initState();
    _getSysPartnerList();
  }

  Future<void> _getSysPartnerList() async {
    logger.d("获取分类广告列表: ${widget.classify.stationId}");
    final ads = adHelper.ads;
    _list = ads
        .where((e) =>
            e.adPlace == AdApiType.NAV_ICON.name &&
            (e.stations != null &&
                e.stations!.any((station) =>
                    station.stationId == widget.classify.stationId)))
        .toList();
  }

  void _onPartnerClick(String id, String link) {
    if (link.isNotEmpty && id.isNotEmpty) {
      httpInstance.post(
        url: "sys/partner/partner/click/report",
        body: {"id": id},
      );
      jumpExternalAddress(link, null);
    }
  }

  // 类型：1-小图，2-大图

  Widget _buildType2() {
    return GridView.count(
      crossAxisCount: 2,
      childAspectRatio: 180 / 94,
      mainAxisSpacing: 8.w,
      crossAxisSpacing: 8.w,
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        bottom: 10.h,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        ..._list.map((e) => GestureDetector(
              onTap: () => _onPartnerClick(e.id!, e.link!),
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: ImageView(
                  e.adImage ?? "",
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildType1() {
    return GridView.count(
      crossAxisCount: 5,
      childAspectRatio: 63 / 85,
      mainAxisSpacing: 8.w,
      crossAxisSpacing: 8.w,
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        bottom: 10.h,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        ..._list.map((e) => GestureDetector(
              onTap: () => _onPartnerClick(e.id!, e.link!),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4.w),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ImageView(
                        e.adImage ?? "",
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Text(
                    "${e.name}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xff000000),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return switch (widget.classify.type) {
      1 => _buildType1(),
      2 => _buildType2(),
      _ => const SizedBox(),
    };
  }
}
