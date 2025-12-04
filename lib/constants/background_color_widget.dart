import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_color.dart' show AppColor;

class BackgroundColorWidget extends StatelessWidget {
  List<Color>? colors;

  Widget child;

  BackgroundColorWidget({required this.child, this.colors});
  @override
  Widget build(BuildContext context) {



    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light,
    );
    // final statusBarHeight = MediaQuery.of(context).padding.top;
    return Column
      (
      children: [
        // Container(
        //   height: statusBarHeight,
        //   color: Colors.white,
        // ),
        Expanded(
          child: Container(
            child: child,
            height: Get.height,
            width: Get.width,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors:colors?? [
                  Colors.white, // Light cyan at bottom
                  AppColor.cBDEBF4,
                  // AppColor.cBDEBF4,
                ],
                stops: [0.5, 1,],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
