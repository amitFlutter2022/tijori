import 'package:flutter/material.dart';

import '../utils/image_view.dart';
import 'app_assets.dart';
import 'app_font.dart';

class CreateReminderButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0XFFFBFBFB),
        borderRadius: BorderRadius.circular(32),
      ),
      child: TextButton.icon(
        onPressed: () {},
        icon: ImageView(path: AppAssets.icNotification, width: 18),
        label: Text('Create reminder', style: w400_14p()),
      ),
    );
  }
}
