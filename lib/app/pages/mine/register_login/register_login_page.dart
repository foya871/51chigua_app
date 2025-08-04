import 'package:chigua_app/app/pages/mine/register_login/register_login_page_controller.dart';
import 'package:chigua_app/common/utils/color.dart';
import 'package:chigua_app/generate/app_image_path.dart';
import 'package:chigua_app/common/components/app_bg_image_button_view.dart';
import 'package:chigua_app/common/components/image_view.dart';
import 'package:chigua_app/common/components/text_field_view.dart';
import 'package:chigua_app/common/components/text_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RegisterLoginPage extends GetView<RegisterLoginPageController> {
  const RegisterLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const ImageView(
          AppImagePath.register_login_bg,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          extendBodyBehindAppBar: true,
          resizeToAvoidBottomInset: true,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(
              color: COLOR.white,
            ),
          ),
          body: _bodyViews(),
        )
      ],
    );
  }

  Widget _bodyViews() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.all(40.w),
      color: Colors.transparent,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 100.w),
            Align(
              alignment: Alignment.centerLeft,
              child: TextView(
                "注册账号",
                textColor: COLOR.white,
                textSize: 30.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 56.w),
            //输入账号
            SizedBox(
              width: double.infinity,
              height: 40.w,
              child: TextFieldView(
                controller: controller.accountTextEditingController,
                hintText: "请输入最少6位数账号/手机号",
                textColor: COLOR.white,
                fontSize: 16.w,
                isFilled: true,
                inputType: TextInputType.emailAddress,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(controller.accountRegExp),
                ],
                fillColor: COLOR.translucent_46,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.w),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
            ),
            SizedBox(height: 26.w),
            //输入密码
            SizedBox(
              width: double.infinity,
              height: 40.w,
              child: TextFieldView(
                controller: controller.passwordTextEditingController,
                obscureText: true,
                hintText: "请输入密码 最少6位字符",
                textColor: COLOR.white,
                fontSize: 16.w,
                inputType: TextInputType.visiblePassword,
                isFilled: true,
                maxLines: 1,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(controller.passwordRegExp),
                ],
                fillColor: COLOR.translucent_46,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.w),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
              ),
            ),
            SizedBox(height: 46.h),
            //注册登陆
            _buildRegisterLoginView(),
            SizedBox(height: 43.h),
            Align(
              alignment: Alignment.centerLeft,
              child: TextView(
                "温馨提示：",
                textColor: COLOR.white,
                textSize: 16.w,
              ),
            ),
            SizedBox(height: 30.h),
            Align(
              alignment: Alignment.centerLeft,
              child: TextView(
                "1.请记住自己的效号密码\n"
                "2.不提供密码修改服务\n"
                "3.不提供密码找回功能",
                textColor: COLOR.white,
                textAlign: TextAlign.start,
                textSize: 16.w,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildRegisterLoginView() {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () => controller.register(),
            child: Container(
              width: double.infinity,
              height: 46.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26.w),
                border: Border.all(
                  width: 1.w,
                  color: COLOR.white,
                ),
              ),
              alignment: Alignment.center,
              child: TextView(
                "注册",
                textSize: 16.w,
                textColor: COLOR.white,
              ),
            ),
          ),
        ),
        SizedBox(width: 30.w),
        Expanded(
          child: InkWell(
            onTap: () => controller.login(),
            child: AppBgImageButtonView(
              width: double.infinity,
              height: 46.h,
              imageBg: AppImagePath.mine_button_bg,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(23.w),
              text: "登陆",
              textColor: COLOR.white,
              textSize: 16.w,
            ),
          ),
        ),
      ],
    );
  }
}
