import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:tijori/main.dart';
import 'package:tijori/routs/route_strings.dart';

import '../utils/image_view.dart';
import 'app_assets.dart';

class SettingsButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(MyApp.isCommercial?RouteStrings.commercialSettingsScreen:RouteStrings.settingsScreen);
       },
      child: ImageView(path: AppAssets.icMenu, width: 52),
    );
  }
}
