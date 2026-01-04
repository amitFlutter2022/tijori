import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';
import 'package:tijori/constants/phone_number_field.dart';

import '../../../constants/app_assets.dart';
import '../../../constants/custom_text_field.dart';
import '../../../routs/route_strings.dart';
import '../../../utils/image_view.dart';

// Registration Screen
class CommercialRegisterScreen2 extends StatefulWidget {
  const CommercialRegisterScreen2({Key? key}) : super(key: key);

  @override
  State<CommercialRegisterScreen2> createState() =>
      _CommercialRegisterScreen2State();
}

class _CommercialRegisterScreen2State extends State<CommercialRegisterScreen2> {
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
                  Text('2', style: w700_18p()),
                  Text('/2', style: w400_14p()),
                ],
              ),
            ),
          ],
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
                                'Continue your registration with Commercial Informations',
                                style: w400_14p(),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Full Name Field
                        CustomTextField(
                          label: '',
                          hint: 'Commercial registration number',
                          controller: _nameController,

                          // required: true,
                        ),
                        SizedBox(height: 15),
                        CustomTextField(
                          label: '',
                          hint: 'License Number (رقم الترخيص)',

                          // required: true,
                        ),

                        SizedBox(height: 15),
                        CustomTextField(
                          label: '',
                          hint: 'Company Address',

                          // required: true,
                        ),

                        SizedBox(height: 15),
                        CustomTextField(
                          label: '',
                          hint: 'Name of the Company',

                          // required: true,
                        ),

                        SizedBox(height: 15),

                        PhoneNumberField(hint: 'Company phone number'),

                        SizedBox(height: 15),

                        PhoneNumberField(hint: 'Company WhatsApp Number'),

                        SizedBox(height: 15),

                        CustomTextField(
                          label: '',
                          hint: 'Company’s Activity (Optional)',

                          // required: true,
                        ),
                        SizedBox(height: 15),

                        CustomTextField(
                          label: '',
                          hint: 'Company establishment date (Optional)',

                          // required: true,
                        ),

                        SizedBox(height: 15),

                        Container(
                          padding: EdgeInsets.all(16),
                          width: Get.width,
                          decoration: BoxDecoration(
                            border: BoxBorder.all(
                              width: 1,
                              color: Color(0X0d000000),
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Folder of the Company', style: w600_14p()),

                              SizedBox(height: 15,),
                              CustomTextField(
                                label: '',
                                hint: 'Upload files of the Company',
                                // required: true,
                              ),
                              SizedBox(height: 15),

                              CustomTextField(
                                label: '',
                                hint: 'Name the Folder  (Optional)',

                                // required: true,
                              ),
                              SizedBox(height: 15),
                              Align(
                                alignment: AlignmentDirectional.centerEnd,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Color(0X0D000000),
                                    borderRadius: BorderRadius.circular(32),
                                  ),
                                  child: TextButton.icon(
                                    onPressed: () {},
                                    icon: ImageView(path: AppAssets.icAdd, width: 18),
                                    label: Text('Add more Files', style: w400_14p()),
                                  ),
                                ),
                              ),

                            ],
                          ),
                        ),

                        // Terms and Conditions Checkbox
                        Row(
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: Checkbox(
                                value: _agreeToTerms,
                                onChanged: (value) {
                                  setState(() {
                                    _agreeToTerms = value ?? false;
                                  });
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
                                onTap: () {
                                  setState(() {
                                    _agreeToTerms = !_agreeToTerms;
                                  });
                                },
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
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // Register Button
                        AppButton.gradient(
                          text: 'REGISTER',
                          onPressed: () {
                            Get.toNamed(
                              RouteStrings.otpScreen,
                              arguments: {
                                'isMobile': true,
                                'isForgotPassword': false,
                              },
                            );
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
