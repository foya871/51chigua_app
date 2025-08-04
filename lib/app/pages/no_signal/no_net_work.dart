import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../app_prepare.dart';
import '../../../common/assets/styles.dart';
import '../../../common/components/easy_toast.dart';
import '../../../common/components/popup/dialog/future_loading_dialog.dart';
import '../../../env/environment_service.dart';
import '../../routes/routes.dart';
import '../../../common/utils/extension.dart';

class NoNetWork extends StatelessWidget {
  const NoNetWork({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.wifi_off,
              color: Colors.grey,
              size: 40.w,
            ),
            SizedBox(height: 10.w),
            Text(
              '断网了!!!\n'
              '请确认您的网络是否正常',
              textAlign: TextAlign.center,
              style: TextStyle(color: Styles.color.greyWhiteText),
            ),
          ],
        ),
      ),
    );
  }
}
