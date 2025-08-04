import 'package:flutter/material.dart';

import '../../assets/styles.dart';

class ExtendTransparentAppBar extends AppBar {
  final bool showBack;

  ExtendTransparentAppBar({this.showBack = true, super.key})
      : super(
          backgroundColor: Styles.color.transparent,
          automaticallyImplyLeading: showBack,
          elevation: 0,
        );
}
