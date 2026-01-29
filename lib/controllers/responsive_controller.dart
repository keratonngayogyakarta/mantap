import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResponsiveController extends GetxController {
  late double width;
  late double height;

  void updateSize(BuildContext context) {
    final mq = MediaQuery.of(context);
    width = mq.size.width;
    height = mq.size.height;
  }

  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1000;
  bool get isDesktop => width >= 1000;

  int get gridCount {
    if (isDesktop) return 4;
    if (isTablet) return 2;
    return 1;
  }

  /// biar card ga gepeng
  double get childAspectRatio {
    if (isDesktop) return 0.95;
    if (isTablet) return 0.85;
    return 0.8;
  }
}
