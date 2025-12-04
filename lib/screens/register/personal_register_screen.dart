import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';
import 'package:tijori/screens/register/personal_register_controller.dart';

import '../../constants/app_assets.dart';
import '../../constants/custom_text_field.dart';
import '../../constants/phone_number_field.dart';
import '../../routs/route_strings.dart';
import '../../utils/image_view.dart';

// Registration Screen
class PersonalRegisterScreen extends StatelessWidget {
  const PersonalRegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PersonalRegisterController());

    return BackgroundColorWidget(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          elevation: 0,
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
          title: Text('Create an Account', style: w700_28p()),
        ),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              // Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Sign In Link
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'I already have an account. ',
                                style: w400_14p(),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed(RouteStrings.signINScreen);
                                },
                                child: Text(
                                  'Sign In',
                                  style: w600_14p().copyWith(
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Full Name Field
                        CustomTextField(
                          label: 'Full Name',
                          hint: 'Enter Full Name',
                          controller: controller.nameController,
                          suffixIcon: ImageView(
                            path: AppAssets.icUser,
                            width: 24,
                            height: 24,
                          ),
                          validator: controller.validateFullName,
                        ),
                        const SizedBox(height: 24),
                        // Phone Number Field
                        PhoneNumberField(
                          label: 'Phone Number',
                          suffixIcon: ImageView(
                            path: AppAssets.icPhone,
                            width: 24,
                            height: 24,
                          ),
                          controller: controller.phoneController,
                          validator: controller.validatePhone,
                        ),
                        const SizedBox(height: 24),
                        // Email Field
                        CustomTextField(
                          label: 'Email',
                          hint: 'E.g.: User@domain.com',
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          suffixIcon: ImageView(
                            path: AppAssets.icMail,
                            width: 24,
                            height: 24,
                          ),
                          validator: controller.validateEmail,
                        ),
                        const SizedBox(height: 24),
                        // Password Field
                        Obx(
                          () => CustomTextField(
                            label: 'Password',
                            hint: '******',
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
                        const SizedBox(height: 24),
                        // Confirm Password Field
                        Obx(
                          () => CustomTextField(
                            label: 'Confirm Password',
                            hint: '******',
                            controller: controller.confirmPasswordController,
                            isPassword: !controller.showConfirmPassword.value,
                            suffixIcon: Container(
                              margin: const EdgeInsetsDirectional.only(end: 12),
                              child: IconButton(
                                onPressed:
                                    controller.toggleConfirmPasswordVisibility,
                                icon: Icon(
                                  controller.showConfirmPassword.value
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.grey[400],
                                  size: 22,
                                ),
                              ),
                            ),
                            validator: controller.validateConfirmPassword,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Terms and Conditions Checkbox
                        Obx(
                          () => Row(
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Checkbox(
                                  value: controller.agreeToTerms.value,
                                  onChanged: (value) {
                                    controller.toggleAgreeToTerms();
                                  },
                                  activeColor: const Color(0xFF4ECDC4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: GestureDetector(
                                  onTap: controller.toggleAgreeToTerms,
                                  child: RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'I have read and accept the ',
                                          style: w400_14p(),
                                        ),
                                        TextSpan(
                                          text: 'terms and conditions.',
                                          style: w600_14p().copyWith(
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Register Button
                        Obx(
                          () => controller.isLoading.value
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : AppButton.gradient(
                                  text: 'REGISTER',
                                  onPressed: controller.register,
                                ),
                        ),

                        const SizedBox(height: 40),
                        const Divider(color: Color(0x0D000000)),
                        const SizedBox(height: 40),

                        Center(
                          child: Text(
                            'Or use social media account to Sign Up',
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
                                text: 'APPLE',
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
                                text: 'GOOGLE',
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
            ],
          ),
        ),
      ),
    );
  }
}
