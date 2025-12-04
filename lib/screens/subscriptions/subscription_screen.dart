import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/create_reminder_button.dart';
import 'package:tijori/constants/settings_button.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_font.dart';
import '../../utils/image_view.dart';

class SubscriptionScreen extends StatefulWidget {
  SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _selectedBillingCycle = 0; // 0: Monthly, 1: Quarterly, 2: Yearly
  int _selectedIndex = 2; // Default to Yearly

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        _buildHeader(),
        SizedBox(height: 16),

        _buildSearchBar(),
        SizedBox(height: 20),

        // Choose your plan title
        Text('Choose your plan', style: w700_28p()),
        SizedBox(height: 20),









        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 60),
            child: Column(
              children: [
                // Billing cycle label
                Text('Billing cycle', style: w400_14p()),

                SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildBillingCycleButton('Monthly', 0, null),
                    SizedBox(width: 20),
                    _buildBillingCycleButton('Quarterly', 1, '-10%'),
                    SizedBox(width: 20),
                    _buildBillingCycleButton('Yearly', 2, '-15%'),
                  ],
                ),

                SizedBox(height: 20),
                _buildPlanCard(
                  planName: 'BASIC',
                  price: '320',
                  currency: 'Kd',
                  billingPeriod: 'Paid annually',
                  features: [
                    PlanFeature(
                      text: 'Storage capacity limits 2GB',
                      isAvailable: true,
                    ),
                    PlanFeature(
                      text: '10 OCR docs quota per month',
                      isAvailable: true,
                    ),
                    PlanFeature(
                      text: 'Live support and direct chat',
                      isAvailable: false,
                    ),
                  ],
                ),
                SizedBox(height: 20),
                _buildPlanCard(
                  planName: 'PRO',
                  price: '450',
                  currency: 'Kd',
                  billingPeriod: 'Paid annually',
                  features: [
                    PlanFeature(
                      text: 'Storage capacity limits 10GB',
                      isAvailable: true,
                    ),
                    PlanFeature(
                      text: '30 OCR docs quota per month',
                      isAvailable: true,
                    ),
                    PlanFeature(
                      text: 'Live support and direct chat',
                      isAvailable: true,
                    ),
                  ],
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          // Profile Image
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage('assets/images/profile.jpg'),
                fit: BoxFit.cover,
              ),
              border: Border.all(color: Colors.grey[300]!, width: 2),
            ),
            // Placeholder if image not found
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                color: Colors.grey[300],
                child: Icon(Icons.person, color: Colors.white, size: 24),
              ),
            ),
          ),

          SizedBox(width: 12),

          // Welcome Text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome', style: w400_14p()),
              Text('Abderahman', style: w700_14p()),
            ],
          ),

          Spacer(),

          // Create Reminder Button
          CreateReminderButton(),
          SizedBox(width: 10),
          // Menu Button
          SettingsButton(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0XFFFBFBFB),
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: TextFormField(
          decoration: InputDecoration(
            hintText: 'Search on subscription list...',
            hintStyle: w400_14p(color: Color(0X80000000)),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [ImageView(path: AppAssets.icSearch, width: 24)],
            ),
            border: InputBorder.none,

            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildBillingCycleButton(String label, int index, String? discount) {
    final isSelected = _selectedBillingCycle == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedBillingCycle = index;
        });
      },
      child: Row(
        children: [
          Text(label, style: w400_14p()),
          if (discount != null)
            Text(discount, style: w400_14p(color: AppColor.cFA3A63)),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String planName,
    required String price,
    required String currency,
    required String billingPeriod,
    required List<PlanFeature> features,
  }) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(planName, style: w700_28p()),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      Text(price, style: w700_32p()),
                      Padding(
                        padding: EdgeInsets.only(top: 8.0),
                        child: Text(currency, style: w600_18p()),
                      ),
                    ],
                  ),
                  Text(billingPeriod, style: w400_12p(color: Colors.grey)),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),

          Divider(color: Color(0XFF1A000000), height: 1),
          SizedBox(height: 10),
          Text('Key features', style: w700_18p()),
          SizedBox(height: 10),
          ...features.map(
            (feature) => Padding(
              padding: EdgeInsets.only(bottom: 10.0),
              child: Row(
                children: [
                  ImageView(
                    path: feature.isAvailable
                        ? AppAssets.icAvailable
                        : AppAssets.icUnavailable,
                    width: 24,
                  ),
                  SizedBox(width: 12),
                  Expanded(child: Text(feature.text, style: w400_14p())),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          AppButton.solid(
            text: 'Subscribe'.toUpperCase(),
            textStyle: w400_14p(color: Colors.white),
            backgroundColor: Color(0XFFFA3A63),
            borderRadius: 32,
            onPressed: () {
              Get.bottomSheet(
                PaymentDetailsScreen(
                  planName: planName,
                  price: price,
                  currency: currency,
                ),
                isScrollControlled: true,
              );
            },
          ),
        ],
      ),
    );
  }
}


class BillingCycleTabBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const BillingCycleTabBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Tabs
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildTab(
              label: 'Monthly',
              index: 0,
              isSelected: selectedIndex == 0,
            ),
            const SizedBox(width: 60),
            _buildTab(
              label: 'Quarterly',
              discount: '(-10%)',
              index: 1,
              isSelected: selectedIndex == 1,
            ),
            const SizedBox(width: 60),
            _buildTab(
              label: 'Yearly',
              discount: '(-15%)',
              index: 2,
              isSelected: selectedIndex == 2,
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Underline indicator
        SizedBox(
          height: 3,
          child: Stack(
            children: [
              // Full width light gray line
              Container(
                height: 1,
                color: Colors.grey.shade300,
              ),
              // Animated indicator
              AnimatedAlign(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                alignment: _getAlignment(),
                child: Container(
                  width: 120,
                  height: 3,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00BCD4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Alignment _getAlignment() {
    switch (selectedIndex) {
      case 0:
        return Alignment.centerLeft;
      case 1:
        return Alignment.center;
      case 2:
        return Alignment.centerRight;
      default:
        return Alignment.centerLeft;
    }
  }

  Widget _buildTab({
    required String label,
    String? discount,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onTabSelected(index),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: label,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? Colors.black87 : Colors.grey.shade500,
                ),
              ),
              if (discount != null)
                TextSpan(
                  text: ' $discount',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: const Color(0xFFFF4D7D),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}





class PlanFeature {
  final String text;
  final bool isAvailable;

  PlanFeature({required this.text, required this.isAvailable});
}

// ============= PAYMENT DETAILS SCREEN =============

class PaymentDetailsScreen extends StatefulWidget {
  final String planName;
  final String price;
  final String currency;

  PaymentDetailsScreen({
    super.key,
    required this.planName,
    required this.price,
    required this.currency,
  });

  @override
  State<PaymentDetailsScreen> createState() => _PaymentDetailsScreenState();
}

class _PaymentDetailsScreenState extends State<PaymentDetailsScreen> {
  int _selectedPaymentMethod = 0; // 0: payments, 1: VISA/MASTER

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Payment details', style: w700_28p()),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.close, size: 24, color: Colors.black87),
                ),
              ],
            ),
          ),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),

            child: Divider(height: 1, color: Color(0X1A000000)),
          ),

          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order Section
                  Text('Order', style: w700_18p(color: AppColor.cFA3A63)),
                  SizedBox(height: 10),

                  // Plan Info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text('PLAN ${widget.planName}', style: w600_18p()),
                          SizedBox(width: 8),
                          Text(
                            'Paid annually',
                            style: w400_12p(color: Colors.grey),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('${widget.price}', style: w700_18p()),
                          Text(' ${widget.currency}', style: w600_14p()),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // Order ID
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('ID ORDER', style: w600_18p()),
                      Text('12345', style: w700_18p()),
                    ],
                  ),

                  SizedBox(height: 20),
                  Divider(height: 1, color: Color(0X1A000000)),
                  SizedBox(height: 20),

                  // Detail Order Section
                  Text(
                    'Detail Order',
                    style: w700_18p(color: AppColor.cFA3A63),
                  ),
                  SizedBox(height: 10),

                  // Sub Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('SUB TOTAL', style: w600_18p()),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('${widget.price}', style: w700_18p()),
                          Text(' ${widget.currency}', style: w600_14p()),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // Fees
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('FEES', style: w600_18p()),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('0', style: w700_18p()),
                          Text(' ${widget.currency}', style: w600_14p()),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('TOTAL', style: w600_18p()),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('${widget.price}', style: w700_18p()),
                          Text(' ${widget.currency}', style: w600_14p()),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Divider(height: 1, color: Color(0X1A000000)),
                  SizedBox(height: 20),

                  // Payment Method Section
                  Text(
                    'Payment Method',
                    style: w700_18p(color: AppColor.cFA3A63),
                  ),
                  SizedBox(height: 10),

                  // Payment Options
                  _buildPaymentOption(
                    label: 'payments',
                    isSelected: _selectedPaymentMethod == 0,
                    showCustomLogo: true,
                    onTap: () {
                      setState(() {
                        _selectedPaymentMethod = 0;
                      });
                    },
                  ),

                  SizedBox(height: 12),

                  _buildPaymentOption(
                    icon: Icons.credit_card,
                    label: 'VISA / MASTER',
                    isSelected: _selectedPaymentMethod == 1,
                    showCustomLogo: false,
                    onTap: () {
                      setState(() {
                        _selectedPaymentMethod = 1;
                      });
                    },
                  ),

                  SizedBox(height: 32),

                  // Proceed Payment Button
                  AppButton.solid(
                    text: 'Proceed payment'.toUpperCase(),
                    onPressed: () {
                      Get.back();
                      Get.bottomSheet(PaymentSuccessDialog(), isScrollControlled: true);
                    },
                    textStyle: w400_14p(color: Colors.white),
                    borderRadius: 32,
                    backgroundColor: AppColor.cFA3A63,
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption({
    IconData? icon,
    required String label,
    required bool isSelected,
    required bool showCustomLogo,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            if (icon != null)
              Icon(icon, size: 28, color: Colors.black87)
            else if (showCustomLogo)
              // Placeholder for custom logo
              Container(
                width: 40,
                height: 28,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    'UP',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
            SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            Spacer(),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Color(0xFFFF4D7D) : Colors.grey[400]!,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFF4D7D),
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

// ============= PAYMENT SUCCESS DIALOG =============

class PaymentSuccessDialog extends StatelessWidget {
  PaymentSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close button
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Icon(Icons.close, size: 28, color: Colors.black87),
            ),
          ),

          SizedBox(height: 20),

          // Success Icon
          Container(
            alignment: Alignment.topCenter,
            height: 230,
            width: Get.width,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 32),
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
                    margin: EdgeInsets.only(top: 0),
                    child: ImageView(
                      path: AppAssets.icLike,
                      width: 180,
                    ),
                  ),
                ),

              ],
            ),
          ),

          SizedBox(height: 10),

          // Success Title
          Text(
            'Payment successfull',
            style: w700_28p(),
          ),

          SizedBox(height: 10),

          // Success Message
          Text(
            'Congrats! Your subscription is active.',
            style: w400_14p()),

          SizedBox(height: 32),

          // Continue Button
          AppButton.solid(
            text: 'Continue'.toUpperCase(),
            backgroundColor: AppColor.cFA3A63,
            textStyle: w400_14p(color: Colors.white),
            borderRadius: 32,
            onPressed: () {
              Get.back();
            },
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
