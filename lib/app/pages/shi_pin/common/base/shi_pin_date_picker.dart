import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:chigua_app/generate/app_image_path.dart';
import '../../../../../common/assets/styles.dart';
import '../../../../../common/components/get_builder.dart';
import '../../../../../common/utils/enum.dart';
import '../../../../../common/utils/extension.dart';

class _Controller extends GetxController {
  final ValueCallback<DateTime>? onSelect;
  DateTime date;

  _Controller({this.onSelect, required DateTime initDate}) : date = initDate;

  void setDate(DateTime t) {
    date = t;
    update();
    onSelect?.call(date);
  }

  void onTapSelect() async {
    if (Get.context == null) return;
    final selected = await showCalendarDatePicker2Dialog(
      context: Get.context!,
      config: CalendarDatePicker2WithActionButtonsConfig(
        lastDate: DateTime.now(),
        calendarType: CalendarDatePicker2Type.single,
        weekdayLabels: ['日', '一', '二', '三', '四', '五', '六'],
        monthBuilder: (
            {decoration,
            isCurrentMonth,
            isDisabled,
            isSelected,
            required month,
            textStyle}) {
          final ch = switch (month) {
            1 => '一',
            2 => '二',
            3 => '三',
            4 => '四',
            5 => '五',
            6 => '六',
            7 => '七',
            8 => '八',
            9 => '九',
            10 => '十',
            11 => '十一',
            12 => '十二',
            _ => '',
          };
          return Text('$ch月');
        },
        okButton: Text(
          '确定',
          style: TextStyle(
            color: const Color(0xfff75159),
            fontSize: Styles.fontSize.sm,
          ),
        ),
        cancelButton: Text(
          '取消',
          style: TextStyle(
            color: const Color(0xff666665),
            fontSize: Styles.fontSize.sm,
          ),
        ),
      ),
      dialogSize: Size(325.w, 400.w),
    );
    if (selected != null && selected.isNotEmpty) {
      setDate(selected.first!);
    }
  }
}

class ShiPinDatePicker extends StatelessWidget {
  final ValueCallback<DateTime> onSelect;
  final DateTime initDate;
  const ShiPinDatePicker({
    super.key,
    required this.onSelect,
    required this.initDate,
  });
  @override
  Widget build(BuildContext context) {
    return LocalGetBuilder(
      init: _Controller(onSelect: onSelect, initDate: initDate),
      builder: (controller) {
        return Container(
          width: 128.w,
          height: 35.w,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xffc4c4c4)),
            borderRadius: Styles.borderRadius.xs,
          ),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatDate(controller.date, ['yyyy', '-', 'mm', '-', 'dd']),
                style: TextStyle(
                  fontSize: Styles.fontSize.s,
                  color: const Color(0xff908c9b),
                ),
              ),
              Image.asset(AppImagePath.shi_pin_calendar,
                  width: 17.w, height: 17.w),
            ],
          ),
        ).onTap(controller.onTapSelect);
      },
    );
  }
}
