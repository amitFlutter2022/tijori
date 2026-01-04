import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/custom_text_field.dart';
import '../../../constants/phone_number_field.dart';
import '../../../routs/route_strings.dart';
import '../../../utils/image_view.dart';

// Registration Screen
class CommercialRegisterScreen1 extends StatefulWidget {
  const CommercialRegisterScreen1({Key? key}) : super(key: key);

  @override
  State<CommercialRegisterScreen1> createState() =>
      _CommercialRegisterScreen1State();
}

class _CommercialRegisterScreen1State extends State<CommercialRegisterScreen1> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _agreeToTerms = false;
  bool _showPassword = false;
  bool _showConfirmPassword = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              SizedBox(width: 16),
              GestureDetector(
                onTap: () => Get.back(),

                child: ImageView(path: AppAssets.icBack, width: 52),
              ),
            ],
          ),
          actions: [
            Container(
              margin: EdgeInsets.only(right: 16),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(0X0D000000),
                shape: BoxShape.circle,
              ),
              child: Row(
                children: [
                  Text('1', style: w700_18p()),
                  Text('/2', style: w400_14p()),
                ],
              ),
            ),
          ],
          title: Text('Create an Account', style: w700_28p()),
        ),
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 10),

              // Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Form(
                    key: _formKey,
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

                        CustomTextField(
                          label: 'The job title',
                          hint: 'Job Title',
                          controller: _nameController,
                          isRequired: true,
                          suffixIcon: ImageView(
                            path: AppAssets.icDown,
                            width: 24,
                            color: Colors.black.withOpacity(0.2),
                            height: 24,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your full name';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 24),

                        // Full Name Field
                        CustomTextField(
                          label: 'Full Name',
                          hint: 'Enter Full Name',
                          controller: _nameController,
                          isRequired: true,
                          suffixIcon: ImageView(
                            path: AppAssets.icUser,
                            width: 24,
                            height: 24,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your full name';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 24),

                        // Phone Number Field
                        PhoneNumberField(
                          label: 'Phone Number',
                          isRequired: true,

                          suffixIcon: ImageView(
                            path: AppAssets.icPhone,
                            width: 24,
                            height: 24,
                          ),

                          controller: _phoneController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your phone number';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 24),

                        // Email Field
                        CustomTextField(
                          label: 'Email',
                          isRequired: true,

                          hint: 'E.g.: User@domain.com',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          suffixIcon: ImageView(
                            path: AppAssets.icMail,
                            width: 24,
                            height: 24,
                          ),

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!GetUtils.isEmail(value)) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 24),

                        // Password Field
                        CustomTextField(
                          label: 'Password',
                          hint: '******',
                          isRequired: true,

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
                          label: 'Confirm Password',
                          hint: '******',
                          isRequired: true,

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




                        const SizedBox(height: 15),

                        // Register Button
                        AppButton.gradient(
                          text: 'NEXT',
                          onPressed: () {
                           Get.toNamed(RouteStrings.commercialRegisterScreen2);
                          },
                        ),

                        const SizedBox(height: 40),
                        Divider(color: Color(0x0D000000)),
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
            ],
          ),
        ),
      ),
    );
  }
}
