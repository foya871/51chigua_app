import 'package:chigua_app/app/api/api.dart';
import 'package:chigua_app/app/model/community/community_model.dart';
import 'package:chigua_app/common/components/ad/ad.dart';
import 'package:chigua_app/common/components/ad_banner/insert_ad.dart';
import 'package:chigua_app/common/components/keep_alive_wrapper.dart';
import 'package:chigua_app/common/components/no_more/no_data.dart';
import 'package:chigua_app/app/pages/community/views/community_cell.dart';
import 'package:chigua_app/common/utils/enum.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityListPage extends StatefulWidget {
  final int dataType;
  final bool? isAttention;
  final bool? isRecommend;
  final String? topicId;

  const CommunityListPage({
    super.key,
    required this.dataType,
    this.isAttention,
    this.isRecommend,
    this.topicId,
  });

  @override
  State createState() {
    return _CommunityListPageState();
  }
}

class _CommunityListPageState extends State<CommunityListPage> {
  late int _page = 1;
  final _pageSize = 50;
  var communityList = <CommunityModel>[];
  late int intervalNum = 0;

  Future<IndicatorResult> initListData(int page, int dataType,
      bool? isAttention, bool? isRecommend, String? topicId) async {
    List<CommunityModel>? resp;
    if (isAttention == true) {
      resp = await Api.getAttentionDynamicList(
        loadType: dataType,
        page: page,
        pageSize: _pageSize,
      );
    } else if (isRecommend == true) {
      resp = await Api.getRecommendDynamicList(
        loadType: dataType,
        page: page,
        pageSize: _pageSize,
      );
    } else {
      if (dataType == 5 || dataType == 6 || dataType == 7 || dataType == 8) {
        int type = 1;
        if (dataType == 5) {
          type = 1;
        } else if (dataType == 6) {
          type = 2;
        } else if (dataType == 7) {
          type = 3;
        } else if (dataType == 8) {
          type = 4;
        }
        resp = await Api.getTopicDynamicList(
          loadType: type,
          classifyId: topicId ?? '',
          page: page,
          pageSize: _pageSize,
        );
      } else {
        resp = await Api.getDynamicList(
          loadType: dataType,
          classifyId: topicId ?? '',
          page: page,
          pageSize: _pageSize,
        );
      }
    }

    if (resp == null) {
      return IndicatorResult.fail;
    }

    setState(() {
      if (page == 1) {
        communityList = resp ?? [];
      } else {
        communityList.addAll(resp ?? []);
      }
    });
    return IndicatorResult.success;
  }

  @override
  void initState() {
    intervalNum = AdUtils().getInsertInterval(AdApiType.INSERT_IMAGE);
    initListData(_page, widget.dataType, widget.isAttention, widget.isRecommend,
        widget.topicId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async {
          _page = 1;
          return initListData(_page, widget.dataType, widget.isAttention,
              widget.isRecommend, widget.topicId);
        },
        onLoad: () async {
          _page++;
          return initListData(_page, widget.dataType, widget.isAttention,
              widget.isRecommend, widget.topicId);
        },
        child: ListView.builder(
            itemCount: communityList.isNotEmpty ? communityList.length : 1,
            itemBuilder: (context, index) {
              if (communityList.isNotEmpty) {
                if (index > 0 &&
                    intervalNum > 0 &&
                    (index + 1) % intervalNum == 0) {
                  return Column(
                    children: [
                      CommunityCell(
                        data: communityList[index],
                      ),
                      InsertAd(
                        adress: AdApiType.INSERT_IMAGE,
                      ).marginOnly(bottom: 8.w),
                    ],
                  );
                }
                return CommunityCell(
                  data: communityList[index],
                );
              } else {
                return const NoData().marginOnly(top: 150.w);
              }
            }),
      ),
    );
  }
}
