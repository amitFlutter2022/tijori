import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';
import 'package:tijori/screens/login/login_controller.dart';

import '../../constants/app_assets.dart';
import '../../constants/custom_text_field.dart';
import '../../routs/route_strings.dart';
import '../../utils/image_view.dart';

// Login Screen
class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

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
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () => Get.back(),
                child: ImageView(path: AppAssets.icBack, width: 52),
              ),
            ],
          ),
          title: Text('kSignIn'.tr, style: w700_28p()),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  // Sign Up Link
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('kIDontHaveAnAccount'.tr, style: w400_14p()),
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(RouteStrings.personalRegisterScreen);
                          },
                          child: Text(
                            'kCreateAnAccount'.tr,
                            style: w600_14p().copyWith(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Email or Phone Field
                  CustomTextField(
                    label: 'kPhoneNumberOrEmail'.tr,
                    hint: 'kEnterYourPhoneNumberOrEmail'.tr,
                    controller: controller.emailOrPhoneController,
                    keyboardType: TextInputType.text,
                    suffixIcon: ImageView(
                      path: AppAssets.icUser,
                      width: 24,
                      height: 24,
                    ),
                    validator: controller.validateEmailOrPhone,
                  ),
                  const SizedBox(height: 24),
                  // Password Field
                  Obx(
                    () => CustomTextField(
                      label: 'kPassword'.tr,
                      hint: 'kStarStarStarStarStarStar'.tr,
                      controller: controller.passwordController,
                      isPassword: !controller.showPassword.value,
                      suffixIcon: Container(
                        margin: const EdgeInsetsDirectional.only(end: 12),
                        child: IconButton(
                          onPressed: controller.togglePasswordVisibility,
                          icon: Icon(
                            controller.showPassword.value
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: Colors.grey[400],
                            size: 22,
                          ),
                        ),
                      ),
                      validator: controller.validatePassword,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(RouteStrings.forgotPasswordScreen);
                    },
                    child: Text(
                      'kIForgotMyPassword'.tr,
                      style: w600_16p().copyWith(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Sign In Button
                  Obx(
                    () => controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : AppButton.gradient(
                            text: 'kSignInButton'.tr,
                            onPressed: controller.login,
                          ),
                  ),
                  const SizedBox(height: 40),
                  const Divider(color: Color(0x0D000000)),
                  const SizedBox(height: 40),
                  Center(
                    child: Text(
                      'kOrUseSocialMediaAccountToSignIn'.tr,
                      style: w400_14p(),
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Social Login Buttons
                  Row(
                    children: [
                      Expanded(
                        child: AppButton.solid(
                          backgroundColor: AppColor.c80FFFFFF,
                          text: 'kApple'.tr,
                          onPressed: () {},
                          textStyle: w500_14p(),
                          image: ImageView(
                            path: AppAssets.icApple,
                            width: 28,
                            height: 28,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton.solid(
                          backgroundColor: AppColor.c80FFFFFF,
                          text: 'kGoogle'.tr,
                          onPressed: () {},
                          textStyle: w500_14p(),
                          image: ImageView(
                            path: AppAssets.icGoogle,
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ],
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
