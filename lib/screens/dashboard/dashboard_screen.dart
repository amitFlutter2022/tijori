import 'package:flutter/material.dart';
import 'package:tijori/constants/app_assets.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/background_color_widget.dart';
import 'package:tijori/screens/home.dart';
import 'package:tijori/screens/subscriptions/subscription_screen.dart';
import 'package:tijori/utils/image_view.dart';

import '../documents/documents_screen.dart';

// Main Home Screen
class DashboardScreen extends StatefulWidget {
  DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeListScreen(),
    DocumentsListScreen(),
    SubscriptionScreen(),
  ];


  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      int next = pageController.page!.round();
      if (_selectedIndex != next) {
        setState(() {
          _selectedIndex = next;
        });
      }
    });
  }


  PageController pageController=PageController();

  @override
  Widget build(BuildContext context) {
    return BackgroundColorWidget(
      colors: [Color(0XFFF5F5F5), Color(0XFFBDEBF5)],
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: PageView(
            onPageChanged: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },

            controller: pageController,
            children: _pages,),
          // bottomNavigationBar: _buildBottomNavBar(),
          bottomNavigationBar: CustomBottomNavigationBar(
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              setState(() {
                pageController.jumpToPage(index);
                _selectedIndex = index;

              });
            },
          ),
        ),
      ),
    );
  }
}

// Quick Action Card Widget

// Project Item Widget

// Milestone Card Widget

class CustomBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: Colors.transparent,
        border: Border.all(color: Colors.white, width: 0.5),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1),
        //     blurRadius: 20,
        //     offset: const Offset(0, 10),
        //   ),
        // ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(
            icon: AppAssets.icHome,
            label: 'Home',
            index: 0,
            isSelected: selectedIndex == 0,
          ),
          _buildNavItem(
            icon: AppAssets.icDocuments,
            label: 'My Documents',
            index: 1,
            isSelected: selectedIndex == 1,
          ),
          _buildNavItem(
            icon: AppAssets.icSubscriptions,
            label: 'Subscription',
            index: 2,
            isSelected: selectedIndex == 2,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required String icon,
    required String label,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onItemSelected(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ImageView(
              path: icon,
              color: !isSelected
                  ? const Color(0X33000000)
                  : const Color(0XFF0D9D99),
              width: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: w400_12p(
                color: !isSelected
                    ? const Color(0X33000000)
                    : const Color(0XFF0D9D99),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
