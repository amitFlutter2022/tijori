import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';
import 'package:tijori/screens/otp/otp_controller.dart';

import '../../constants/app_assets.dart';
import '../../utils/image_view.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController());
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: w600_18p(),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.cF3FAFC),
        borderRadius: BorderRadius.circular(100),
      ),
    );

    return BackgroundColorWidget(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          leadingWidth: Get.width * 0.2,
          leading: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(width: 16),
              GestureDetector(
                onTap: () => Get.back(),

                child: ImageView(path: AppAssets.icBack, width: 52),
              ),
            ],
          ),
          title: Text('kOTP'.tr, style: w700_28p()),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  // Sign In Link
                  Center(
                    child: Text(
                      'kWeSentAOneTimePassword'.tr,
                      style: w400_14p(),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('kTo'.tr + ' ', style: w400_14p()),
                        Text(controller.getDisplayContact(), style: w700_18p()),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    alignment: Alignment.topCenter,
                    height: 250,
                    width: Get.width,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Stack(
                          fit: StackFit.expand,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              child: Column(
                                children: [
                                  Container(
                                    width: 195,
                                    height: 195,
                                    decoration: BoxDecoration(
                                      color: AppColor.cF3FAFC,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Align(
                              alignment: AlignmentGeometry.topCenter,
                              child: Container(
                                margin: EdgeInsets.only(top: 32),
                                child: ImageView(
                                  path: AppAssets.icPassword,
                                  width: 180,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Align(
                          alignment: AlignmentGeometry.topCenter,
                          child: Container(
                            margin: EdgeInsets.only(top: 170),
                            child: Pinput(
                              controller: controller.otpController,
                              length: 4,
                              defaultPinTheme: defaultPinTheme
                                  .copyDecorationWith(color: AppColor.cF3FAFC),
                              validator: controller.validateOtp,
                              pinputAutovalidateMode:
                                  PinputAutovalidateMode.onSubmit,
                              showCursor: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Obx(
                    () => controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : AppButton.gradient(
                            text: 'kVerify'.tr,
                            textStyle: w400_14p(color: Colors.white),
                            onPressed: controller.verifyOtp,
                          ),
                  ),

                  const SizedBox(height: 40),
                  Divider(color: Color(0x0D000000)),
                  const SizedBox(height: 40),

                  Center(
                    child: Text(
                      controller.isMobileOtp
                          ? 'kIDontHaveMyPhoneRightNow'.tr
                          : 'kICantGetAccessToMyEmailRightNow'.tr,
                      style: w400_14p(),
                    ),
                  ),

                  const SizedBox(height: 40),

                  Obx(
                    () => controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : AppButton.solid(
                            text: controller.isMobileOtp
                                ? 'kSendOTPByEmail'.tr
                                : 'kSendOTPByPhone'.tr,
                            textStyle: w400_14p(),
                            onPressed: controller.switchOtpMethod,
                          ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
