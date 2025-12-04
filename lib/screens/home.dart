import 'package:flutter/material.dart';
import 'package:tijori/constants/app_assets.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/app_font.dart';
import 'package:tijori/constants/create_reminder_button.dart';
import 'package:tijori/constants/settings_button.dart';
import 'package:tijori/main.dart';
import 'package:tijori/utils/image_view.dart';

// Model Classes
class Project {
  final String name;
  final String icon;
  final bool isExpanded;

  Project({required this.name, required this.icon, this.isExpanded = false});
}

class Milestone {
  final String title;
  final String project;
  final DateTime date;
  final String storage;

  Milestone({
    required this.title,
    required this.project,
    required this.date,
    required this.storage,
  });
}

class PaymentAlert {
  final String title;
  final DateTime dueDate;
  final String amount;
  final String status;

  PaymentAlert({
    required this.title,
    required this.dueDate,
    required this.amount,
    required this.status,
  });
}

// Main Home Screen
class HomeListScreen extends StatefulWidget {
  HomeListScreen({Key? key}) : super(key: key);

  @override
  State<HomeListScreen> createState() => _HomeListScreenState();
}

class _HomeListScreenState extends State<HomeListScreen> {
  // Sample data
  final List<Project> projects = [
    Project(name: 'Construction Villa Hazmi', icon: 'folder'),
    Project(name: 'Values assets', icon: 'folder'),
    Project(name: 'Construction Apartment Fahd', icon: 'folder'),
    Project(name: 'Summer trip 2025', icon: 'folder'),
  ];

  final List<Milestone> milestones = [
    Milestone(
      title: 'Land preparation for villa construction',
      project: 'Construction Villa Hazmi',
      date: DateTime(2025, 7, 12),
      storage: '40,000 Kd (20%)',
    ),
    Milestone(
      title: 'Design and Planning',
      project: 'Construction Apartment Fahd',
      date: DateTime(2025, 7, 24),
      storage: '25,000 Kd (30%)',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        _buildHeader(),

        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16),

                // Search Bar
                _buildSearchBar(),

                SizedBox(height: 20),

                // Storage Indicator
                _buildStorageIndicator(),

                SizedBox(height: 24),

                // Advertisement Banner
                if(!MyApp.isCommercial)
                _buildAdBanner(),
                if(!MyApp.isCommercial)
                SizedBox(height: 24),

                // Quick Actions
                _buildQuickActions(),

                SizedBox(height: 20),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(color: Color(0X0D000000), height: 1),
                ),
                SizedBox(height: 20),

                // Ongoing Projects
                _buildOngoingProjects(),

                SizedBox(height: 24),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(color: Color(0X0D000000), height: 1),
                ),
                SizedBox(height: 24),

                // Upcoming Milestones
                _buildUpcomingMilestones(),

                SizedBox(height: 24),

                // Payment Alerts
                _buildPaymentAlerts(),

                SizedBox(height: 100), // Space for bottom nav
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
          SettingsButton()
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
            hintText: 'Search...',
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

  Widget _buildStorageIndicator() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Available Storage', style: w700_14p()),
              Text('32%', style: w700_14p()),
            ],
          ),
          SizedBox(height: 8),
          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.34,
              minHeight: 8,
              backgroundColor: Color(0xFFE8F6F8),
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF6B6B)),
            ),
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Text('753 MB ', style: w700_14p()),
              Text('of 2 GB', style: w400_14p()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAdBanner() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: Color(0xFF2C3E50),
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage('assets/images/ad_banner.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            // Dark overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),
            // Ad content
            Center(
              child: Text('YOUR AD HERE', style: w400_24p(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _QuickActionCard(
              icon: AppAssets.icContracts,
              title: 'CONTRACTS',
              onTap: () {},
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: _QuickActionCard(
              icon: AppAssets.icWarranties,
              title: 'WARRANTIES',
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOngoingProjects() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: Text('Ongoing Projects', style: w700_28p())),

                  ImageView(path: AppAssets.icGrid, width: 24),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Color(0X0D000000),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        ImageView(path: AppAssets.icAdd, width: 18),
                        SizedBox(width: 4),
                        Text('Add Bucket', style: w400_14p()),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text('My documents of actual projects', style: w400_14p()),
            ],
          ),
        ),
        SizedBox(height: 12),
        // Projects List
        ...projects.map((project) => _ProjectItem(project: project)),
      ],
    );
  }

  Widget _buildUpcomingMilestones() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Upcoming Milestones', style: w700_28p()),
              SizedBox(height: 10),
              Text(
                'Your next milestones to follow your project',
                style: w400_14p(),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        // Milestones List
        ...milestones.map((milestone) => _MilestoneCard(milestone: milestone)),
      ],
    );
  }

  Widget _buildPaymentAlerts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Payment Alerts', style: w700_28p()),
              SizedBox(height: 10),
              Text('You don\'t miss your next payment', style: w400_14p()),
            ],
          ),
        ),
        SizedBox(height: 16),
        // Payment Card
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color(0X0D000000),
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: Text('Payment', style: w400_14p()),
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Next', style: w700_14p(color: AppColor.cFA3A63)),
                        SizedBox(width: 8),
                        Text('11 August 2025', style: w400_14p()),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0X1a000000), width: 1),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('Design and Planning', style: w700_18p()),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SizedBox(height: 4),
                          Row(
                            children: [
                              ImageView(
                                path: AppAssets.icPercentage,
                                width: 24,
                              ),
                              SizedBox(width: 4),
                              Text('25,000 Kd (30%)', style: w400_14p()),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF4ECDC4),
        unselectedItemColor: Colors.grey[400],
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_outlined),
            label: 'My Documents',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Milestones',
          ),
        ],
      ),
    );
  }
}

// Quick Action Card Widget
class _QuickActionCard extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onTap;

  _QuickActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageView(path: icon, width: 24),

            SizedBox(height: 8),
            Text(title, style: w700_18p()),
          ],
        ),
      ),
    );
  }
}

// Project Item Widget
class _ProjectItem extends StatelessWidget {
  final Project project;

  _ProjectItem({required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: ImageView(path: AppAssets.icFolder, width: 24),
        title: Text(project.name, style: w700_14p()),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ImageView(path: AppAssets.icDown, width: 24),
            SizedBox(width: 8),
            ImageView(path: AppAssets.icMore, width: 24),
          ],
        ),
      ),
    );
  }
}

// Milestone Card Widget
class _MilestoneCard extends StatelessWidget {
  final Milestone milestone;

  _MilestoneCard({required this.milestone});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Color(0X1A000000), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(milestone.title, style: w700_18p()),
                SizedBox(height: 10),
                Row(
                  children: [
                    ImageView(path: AppAssets.icFolder, width: 24),
                    SizedBox(width: 10),
                    Text(milestone.project, style: w700_14p()),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ImageView(path: AppAssets.icCalender, width: 24),
                        SizedBox(width: 8),
                        Text(
                          '${milestone.date.day} Jul ${milestone.date.year}',
                          style: w400_14p(),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        ImageView(path: AppAssets.icPercentage, width: 24),

                        SizedBox(width: 8),
                        Text(milestone.storage, style: w400_14p()),
                      ],
                    ),

                    ImageView(path: AppAssets.icEdit, width: 24),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 10),

          AppButton.gradient(
            text: 'View details'.toUpperCase(),
            borderRadius: 32,
            textStyle: w400_14p(color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
