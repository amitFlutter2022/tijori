import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';

import '../../constants/app_assets.dart';
import '../../constants/custom_text_field.dart';
import '../../routs/route_strings.dart';
import '../../utils/image_view.dart';

// Registration Screen
class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({Key? key}) : super(key: key);

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  // Controllers
  bool _showPassword = false;
  bool _showConfirmPassword = false;
  @override
  void dispose() {
     _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundColorWidget(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(surfaceTintColor: Colors.transparent,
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
          title: Text('New Password', style: w700_28p()),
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
                    child: Text('Please enter a new password', style: w400_14p()),
                  ),

                  const SizedBox(height: 40),


                  CustomTextField(
                    label: 'New Password',
                    hint: '******',
                    controller: _passwordController,
                    isPassword: !_showPassword,
                    suffixIcon: Container(
                      margin: EdgeInsets.only(right: 12),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            _showPassword = !_showPassword;
                          });
                        },
                        icon: Icon(
                          _showPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: Colors.grey[400],
                          size: 22,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  // Confirm Password Field
                  CustomTextField(
                    label: 'Confirm New Password',
                    hint: '******',
                    controller: _confirmPasswordController,
                    isPassword: !_showConfirmPassword,
                    suffixIcon: Container(
                      margin: EdgeInsets.only(right: 12),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            _showConfirmPassword = !_showConfirmPassword;
                          });
                        },
                        icon: Icon(
                          _showConfirmPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: Colors.grey[400],
                          size: 22,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),


                  const SizedBox(height: 20),

                  // Terms and Conditions Checkbox

                  // Register Button
                  AppButton.gradient(
                    text: 'Change Password'.toUpperCase(),
                    onPressed: () {
                      Get.offAllNamed(RouteStrings.passwordChangedScreen);
                    },
                  ),

                  const SizedBox(height: 40),
                  Divider(color: Color(0x0D000000)),
                  const SizedBox(height: 40),

                  Center(
                    child: Text(
                      'Or use social media account to Sign In',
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
                      SizedBox(width: 12),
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
      ),
    );
  }
}
