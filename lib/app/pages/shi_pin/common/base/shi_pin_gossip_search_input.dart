import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/assets/styles.dart';
import '../../../../../common/utils/enum.dart';

class ShiPinGossipSearchInput extends StatefulWidget {
  final ValueCallback<String>? onSearch;
  const ShiPinGossipSearchInput({
    super.key,
    this.onSearch,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<ShiPinGossipSearchInput> {
  final _inputController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) return;
      _callSearch();
    });
    super.initState();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _inputController.dispose();
    super.dispose();
  }

  void _callSearch() {
    if (widget.onSearch == null) return;
    final input = _inputController.text;
    widget.onSearch!.call(input);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 232.w,
      height: 36.w,
      clipBehavior: Clip.hardEdge,
      alignment: Alignment.center,
      margin: EdgeInsets.only(right: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      decoration: BoxDecoration(
          borderRadius: Styles.borderRadius.xxl, color: Styles.color.inputBg),
      child: Flex(
        direction: Axis.horizontal,
        children: [
          Image.asset(
            AppImagePath.icons_search,
            width: 20.w,
            height: 20.w,
          ),
          Expanded(
            child: TextField(
              style: TextStyle(color: Colors.black, fontSize: 13.w),
              controller: _inputController,
              focusNode: _focusNode,
              autofocus: false,
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              onEditingComplete: _callSearch,
              decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(bottom: 11.w, left: 9.w),
                  hintText: "请输入您要搜索的内容",
                  hintStyle: TextStyle(
                    color: Styles.color.inputHintText,
                    fontSize: Styles.fontSize.s,
                  ),
                  enabledBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                  focusedBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
            ),
          )
        ],
      ),
    );
  }
}
