import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

abstract class AdaptiveStatefulState<T extends StatefulWidget>
    extends State<T> {
  Widget buildMobile() {
    return Platform.isIOS ? buildIos() : buildAndroid();
  }

  Widget buildDesktop() {
    return Platform.isMacOS ? buildMacIos() : buildWindow();
  }

  Widget buildIos() {
    return buildNotSupportPlatformWidget();
  }

  Widget buildAndroid() {
    return buildNotSupportPlatformWidget();
  }

  Widget buildWindow() {
    return buildNotSupportPlatformWidget();
  }

  Widget buildMacIos() {
    return buildNotSupportPlatformWidget();
  }

  Widget buildWeb() {
    return buildNotSupportPlatformWidget();
  }

  Widget buildNotSupportPlatformWidget() {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: Column(
        children: [
          Text(
            'Not support ${Platform.operatingSystem}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }

  bool get isMobile => isMobileSize || Platform.isIOS || Platform.isAndroid;
  bool get isDesktop => Platform.isMacOS || Platform.isWindows;
  bool get isWeb => kIsWeb && !isMobileSize;

  bool get isMobileSize => MediaQuery.of(context).size.width < 600;
  // bool get isTabletSize => MediaQuery.of(context).size.width > 600 && MediaQuery.of(context).size.width < 960;
  // bool get isDesktopSize => MediaQuery.of(context).size.width > 960 && MediaQuery.of(context).size.width < 1264;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        isWeb
            ? buildWeb()
            : isMobile
            ? buildMobile()
            : isDesktop
            ? buildDesktop()
            : Container(),
        // Center(
        //   child: Text('''width: ${size.width}, height: ${size.height}
        //   isMobile:'''),
        // )
      ],
    );
  }
}
