import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tijori/constants/app_assets.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/screens/onboarding/onboarding_controller.dart';

import '../../constants/background_color_widget.dart';
import '../../routs/route_strings.dart';
import '../../utils/image_view.dart';

class OnboardingScreen extends StatelessWidget {
  final OnboardingController controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundColorWidget(

        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('العربية', style: w400_14p()),
                  SizedBox(width: 10),
                  ImageView(path: AppAssets.kuwaitFlag, width: 24, height: 24),
                ],
              ),
              SizedBox(height: 48),

              ImageView(path: AppAssets.logo, width: 100),

              CarouselSlider(
                options: CarouselOptions(
                  height: Get.height * 0.50,
                  autoPlayInterval: Duration(seconds: 5),

                  viewportFraction: 1.0,
                  enableInfiniteScroll: false,
                  enlargeCenterPage: false,
                  autoPlay: true,
                  //  autoPlayInterval: Duration(seconds: 1),
                  autoPlayCurve: Curves.easeInOut,
                  pauseAutoPlayOnTouch: true,
                  onPageChanged: (index, reason) {
                    controller.onPageChanged(index);
                  },
                ),
                items: [getContent(), getContent(), getContent(), getContent()],
              ),

              /// Indicator
              Obx(() {
                return AnimatedSmoothIndicator(
                  activeIndex: controller.currentPage.value,
                  count: 4,
                  effect: ExpandingDotsEffect(
                    activeDotColor: AppColor.cFA3A63,
                    dotColor: Colors.white,
                    dotHeight: 8,
                    dotWidth: 8,
                    spacing: 4,
                  ),
                );
              }),
Spacer(),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 34),
                child: Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: AppButton.solid(
                          text: 'SKIP',
                          backgroundColor: AppColor.c80FFFFFF,
                          textStyle: w400_14p(),
                          onPressed: () {
                            Get.offNamed(RouteStrings.welcomeScreen);
                          },
                        ),
                      ),
                      controller.currentPage.value < 3
                          ? Container()
                          : Expanded(
                              child: Container(
                                margin: EdgeInsets.only(left: 10),
                                child: AppButton.gradient(
                                  text: 'ENJOY THE APP',
                                   textStyle: w700_14p(color: Colors.white),
                                  onPressed: () {
                                    Get.offNamed(RouteStrings.welcomeScreen);
                                  },
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40,)
            ],
          ),
        ),
      ),
    );
  }

  Widget getContent() {
    return Obx(
      () => Column(
        children: [
          ImageView(
            path:
                controller.currentPage.value == 0 ||
                    controller.currentPage.value == 2
                ? AppAssets.welcomeScreenBanner1
                : AppAssets.welcomeScreenBanner2,
            height: Get.height * 0.32,
            fit:
                controller.currentPage.value == 0 ||
                    controller.currentPage.value == 2
                ? BoxFit.cover
                : BoxFit.contain,
            width: Get.width,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 52),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Organize Your Life', style: w700_28p()),

                SizedBox(height: 10),

                Text(
                  'Enable homeowners and contractors to collaborate within organized, project-centric environments.',
                  textAlign: TextAlign.center,
                  style: w400_14p().copyWith(height: 2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
