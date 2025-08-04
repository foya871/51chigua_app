import 'package:chigua_app/app/routes/routes_parameters_jump.dart';
import 'package:chigua_app/app/services/storage_service.dart';
import 'package:chigua_app/common/components/customize_alert.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:universal_html/html.dart' as html;

import '../../../common/components/safe_state.dart';
import '../../../common/utils/ad_jump.dart';
import '../../../common/utils/logger.dart';
import '../../api/login.dart';

class AppWebViewPage extends StatefulWidget {
  final String url;
  final bool showScrollBar;
  const AppWebViewPage({
    super.key,
    required this.url,
    this.showScrollBar = false,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<AppWebViewPage> {
  final gestureRecognizers = <Factory<DragGestureRecognizer>>{}
    ..add(Factory<VerticalDragGestureRecognizer>(
      () => VerticalDragGestureRecognizer(),
    ))
    ..add(Factory<HorizontalDragGestureRecognizer>(
      () => HorizontalDragGestureRecognizer(),
    ));

  @override
  void initState() {
    super.initState();
    html.window.addEventListener('message', _messageListener);
  }

  @override
  void dispose() {
    html.window.removeEventListener('message', _messageListener);
    super.dispose();
  }

  void _messageListener(html.Event event) {
    if (event is html.MessageEvent && event.data is String) {
      _handleEvent(event.data);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          Expanded(
            child: InAppWebView(
              gestureRecognizers: gestureRecognizers,
              initialSettings: InAppWebViewSettings(
                verticalScrollBarEnabled: widget.showScrollBar,
                horizontalScrollBarEnabled: widget.showScrollBar,
              ),
              initialUrlRequest: URLRequest(url: WebUri(widget.url)),
              onWebViewCreated: (controller) {
                // _webViewController = controller;
                // _addListeners(controller);
              },
              onConsoleMessage: (controller, consoleMessage) async {
                if (kIsWeb) return;
                final event = consoleMessage.message;
                _handleEvent(event);
              },
            ),
          ),
        ]),
      ),
    );
  }
}

void _handleEvent(String event) => switch (event) {
      'undefined' || 'wallet' || 'startWallet' => Get.toMembershipCenterGold(),
      'back' => Get.back(),
      'auth' => _handleAuth(),
      _ => logger.d('unhandled event $event'),
    };

void _handleAuth() {
  CustomizeAlert(
    Get.context!,
    title: 'token过期，请点击确定重新初',
    okAction: () async {
      Get.back();
      final localStore = Get.find<StorageService>();
      await loginAPI(localStore.deviceId ?? '');
      jump2Ai();
    },
  );
}
