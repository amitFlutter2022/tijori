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
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
          title: Text('Forgot Password', style: w700_28p()),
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
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Please enter your email to send OTP for verification',
                      style: w400_14p().copyWith(height: 1.4),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Email Field
                  CustomTextField(
                    label: 'Email',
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
                        return 'Please enter Email';
                      }
                      if (!GetUtils.isEmail(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),



                  const SizedBox(height: 20),


                  // Register Button
                  AppButton.gradient(
                    text: 'Send OTP'.toUpperCase(),
                    onPressed: () {
                      Get.toNamed(RouteStrings.otpScreen,arguments: {'isMobile':false,'isForgotPassword':true});
                    },
                  ),

                  const SizedBox(height: 40),
                  Divider(color: Color(0x0D000000)),
                  const SizedBox(height: 40),

                  Center(
                    child: Text(
                      'I can’t get access to my email box right now',
                      style: w400_14p(),
                    ),
                  ),

                  const SizedBox(height: 40),

                   AppButton.solid(text: 'Send OTP by Phone'.toUpperCase(),textStyle:w400_14p(),onPressed: (){
                     Get.toNamed(RouteStrings.otpScreen,arguments: {'isMobile':true,'isForgotPassword':true});

                   }),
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
