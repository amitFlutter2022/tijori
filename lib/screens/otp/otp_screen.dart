import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../constants/app_assets.dart';
import '../../utils/image_view.dart';

// Registration Screen
class OtpScreen extends StatefulWidget {
  const OtpScreen({Key? key}) : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  bool isMobileOtp = Get.arguments['isMobile'];
  bool isForgotPassword = Get.arguments['isForgotPassword'];

  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showPassword = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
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
          title: Text('OTP', style: w700_28p()),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  // Sign In Link
                  Center(
                    child: Text(
                      'We sent a One Time Password ',
                      style: w400_14p(),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('to ', style: w400_14p()),
                        Text(
                          isMobileOtp ? '+965 45** **9' : 'ab...@...il.com',
                          style: w700_18p(),
                        ),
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
                            child: Form(
                              key: formKey,
                              child: Pinput(
                                length: 4,
                                defaultPinTheme: defaultPinTheme
                                    .copyDecorationWith(
                                      color: AppColor.cF3FAFC,
                                    ),

                                // onCompleted: (pin) => controller.enteredOtp.value = pin,
                                // validator: (value) {
                                //   if (value == null || value.length != 4) {
                                //     return StringConstant.kEnterValidOTP;
                                //   }
                                //   return null;
                                // },
                                pinputAutovalidateMode:
                                    PinputAutovalidateMode.onSubmit,
                                showCursor: true,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppButton.gradient(
                    text: 'VERIFY',
                    textStyle: w400_14p(color: Colors.white),
                    onPressed: () {
                      Get.offAllNamed(
                        isForgotPassword
                            ? RouteStrings.passwordChangedScreen
                            : RouteStrings.accountCreatedScreen,
                      );
                    },
                  ),

                  const SizedBox(height: 40),
                  Divider(color: Color(0x0D000000)),
                  const SizedBox(height: 40),

                  Center(
                    child: Text(
                      isMobileOtp
                          ? 'I don’t have my phone right now'
                          : "I can’t get access to my email box right now",
                      style: w400_14p(),
                    ),
                  ),

                  const SizedBox(height: 40),

                  AppButton.solid(
                    text: isMobileOtp
                        ? 'Send OTP by email'
                        : 'Send OTP by Phone'.toUpperCase(),
                    textStyle: w400_14p(),
                    onPressed: () {
                      Get.toNamed(RouteStrings.otpScreen,arguments: {'isMobile':isMobileOtp,'isForgotPassword':false});
                    },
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
