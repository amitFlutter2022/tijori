import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/create_reminder_button.dart';
import 'package:tijori/constants/settings_button.dart';
import 'package:tijori/routs/route_strings.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_font.dart';
import '../../utils/image_view.dart';

class DocumentsListScreen extends StatefulWidget {
  const DocumentsListScreen({super.key});

  @override
  State<DocumentsListScreen> createState() => _DocumentsListScreenState();
}

class _DocumentsListScreenState extends State<DocumentsListScreen> {
  final Set<int> _expandedFolders = {0}; // First folder expanded by default

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),

        SizedBox(height: 16),

        // Search Bar
        _buildSearchBar(),
        SizedBox(height: 20),

        _buildOngoingProjects(),

        const SizedBox(height: 10),

        // Documents List
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildExpandableFolder(
                index: 0,
                title: 'Construction Villa Hazmi',
                isExpanded: _expandedFolders.contains(0),
                children: [
                  _buildSection(
                    title: 'Contracts',
                    items: [
                      DocumentItem(
                        icon: Icons.description_outlined,
                        title: 'Contract construction Villa Hazmi',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {
                          Get.toNamed(RouteStrings.contractDetailScreen);
                        },
                      ),
                    ],
                  ),

                  _buildSection(
                    title: 'Warranties',
                    items: [
                      DocumentItem(
                        icon: Icons.verified_user_outlined,
                        title: 'Warranty construction Villa Hazmi',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {},
                      ),
                      DocumentItem(
                        icon: Icons.verified_user_outlined,
                        title: 'Warranty House Fire',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              _buildExpandableFolder(
                index: 0,
                title: 'Construction Villa Hazmi',
                isExpanded: _expandedFolders.contains(1),
                children: [
                  _buildSection(
                    title: 'Contracts',
                    items: [
                      DocumentItem(
                        icon: Icons.description_outlined,
                        title: 'Contract construction Villa Hazmi',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {
                          Get.toNamed(RouteStrings.contractDetailScreen);
                        },
                      ),
                    ],
                  ),
                  _buildSection(
                    title: 'Warranties',
                    items: [
                      DocumentItem(
                        icon: Icons.verified_user_outlined,
                        title: 'Warranty construction Villa Hazmi',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {},
                      ),
                      DocumentItem(
                        icon: Icons.verified_user_outlined,
                        title: 'Warranty House Fire',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),

              _buildExpandableFolder(
                index: 0,
                title: 'Construction Villa Hazmi',
                isExpanded: _expandedFolders.contains(2),
                children: [
                  _buildSection(
                    title: 'Contracts',
                    items: [
                      DocumentItem(
                        icon: Icons.description_outlined,
                        title: 'Contract construction Villa Hazmi',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {
                          Get.toNamed(RouteStrings.contractDetailScreen);
                        },
                      ),
                    ],
                  ),
                  _buildSection(
                    title: 'Warranties',
                    items: [
                      DocumentItem(
                        icon: Icons.verified_user_outlined,
                        title: 'Warranty construction Villa Hazmi',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {},
                      ),
                      DocumentItem(
                        icon: Icons.verified_user_outlined,
                        title: 'Warranty House Fire',
                        subtitle: 'Remaining: 30 days',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ],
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
                  Expanded(child: Text('List of documents', style: w700_28p())),

                  ImageView(path: AppAssets.icGrid, width: 24),
                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(RouteStrings.addBucketScreen);
                    },
                    child: Container(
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
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text('My documents created', style: w400_14p()),
            ],
          ),
        ),
        // SizedBox(height: 12),
        // // Projects List
        // ...projects.map((project) => _ProjectItem(project: project)),
      ],
    );
  }

  Widget _buildExpandableFolder({
    required int index,
    required String title,
    required bool isExpanded,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isExpanded ? Color(0xFF00BCD4) : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Folder Header
          InkWell(
            onTap: () {
              setState(() {
                if (_expandedFolders.contains(index)) {
                  _expandedFolders.remove(index);
                } else {
                  _expandedFolders.add(index);
                }
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  ImageView(path: AppAssets.icFolder, width: 24),
                  const SizedBox(width: 12),
                  Expanded(child: Text(title, style: w700_14p())),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.black87,
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: Colors.black87),
                    onPressed: () => _showFolderMenu(context),
                  ),
                ],
              ),
            ),
          ),
          // Expanded Content
          if (isExpanded)
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(children: children),
            ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<DocumentItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: w700_14p(color: AppColor.cFA3A63)),
              ImageView(path: AppAssets.icRedAdd, width: 32),
            ],
          ),
        ),
        ...items.map((item) => _buildDocumentItem(item)),
      ],
    );
  }

  Widget _buildDocumentItem(DocumentItem item) {
    return InkWell(
      onTap: item.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),

        child: Column(
          children: [
            SizedBox(height: 10),
            Row(
              children: [
                ImageView(path: AppAssets.icReceipt, width: 24),
                const SizedBox(width: 5),
                Expanded(child: Text(item.title, style: w700_14p())),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                ImageView(
                  path: AppAssets.icCalender,
                  width: 24,
                  color: Colors.grey,
                ),

                const SizedBox(width: 5),
                Text(item.subtitle, style: w400_14p(color: Colors.grey)),
              ],
            ),
            SizedBox(height: 15),
            Divider(color: Color(0X1A000000), height: 1),
            SizedBox(height: 5),
          ],
        ),
      ),
    );
  }

  void _showFolderMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF2C2C2C),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.link, color: Colors.white),
              title: const Text(
                'Share link',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.white),
              title: const Text(
                'Delete folder',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? const Color(0xFF2196F3) : const Color(0xFF94B8C4),
          size: 28,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isSelected
                ? const Color(0xFF2196F3)
                : const Color(0xFF94B8C4),
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class DocumentItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  DocumentItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
}

// ============= CONTRACT DETAIL SCREEN =============
