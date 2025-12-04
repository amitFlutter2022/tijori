import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:tijori/routs/route_strings.dart';

import '../utils/image_view.dart';
import 'app_assets.dart';

class BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(RouteStrings.settingsScreen);
      },
      child: ImageView(path: AppAssets.icMenu, width: 52),
    );
  }
}
