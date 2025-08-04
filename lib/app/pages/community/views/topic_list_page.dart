import 'package:chigua_app/app/model/community/topic_model.dart';
import 'package:chigua_app/app/pages/community/views/topic_label_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:chigua_app/common/components/base_refresh/base_refresh_widget.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/common/utils/extension.dart';
import 'package:chigua_app/app/pages/community/controllers/topic_list_page_controller.dart';

class TopicListPage extends StatelessWidget {
  final TopicModel topic;

  TopicListPage({super.key, required this.topic});

  final controller = Get.put(TopicListPageController());

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.color_666666),
      title: Text(
        "选择话题",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 18.w,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildBodyView(BuildContext context) {
    return Obx(() {
      return GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 20.w,
          childAspectRatio: 84.w / 30.w,
        ),
        itemBuilder: (context, index) {
          return TopicLabelCell(
            topic: controller.topics[index],
          ).onOpaqueTap(() {
            Navigator.pop(context, controller.topics[index]);
          });
        },
        itemCount: controller.topics.length,
      ).marginOnly(left: 16.w, right: 16.w);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BaseRefreshWidget(
        controller,
        child: _buildBodyView(context),
      ),
    );
  }
}
