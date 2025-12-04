import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tijori/constants/app_button.dart';
import 'package:tijori/constants/app_color.dart';
import 'package:tijori/constants/custom_text_field.dart';
import 'package:tijori/constants/settings_button.dart';
import 'package:tijori/screens/add_bucket/add_category/category_name_sheet.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_font.dart';
import '../../constants/background_color_widget.dart';
import '../../constants/create_reminder_button.dart';
import '../../main.dart';
import '../../utils/image_view.dart';

class AddBucketScreen extends StatefulWidget {
  AddBucketScreen({super.key});

  @override
  State<AddBucketScreen> createState() => _AddBucketScreenState();
}

class _AddBucketScreenState extends State<AddBucketScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _documentController = TextEditingController();

  String _selectedCategory = '/chooseContractCategoryScreen';

    List<CategoryItem> _categories =[];

  @override
  void initState() {
    super.initState();
    _selectedCategory = 'contract'; // Default selection



    if(MyApp.isCommercial)
      _categories = [
        CategoryItem(
          id: '/chooseContractCategoryScreen',
          title: 'Contract',
          icon: AppAssets.icBucketContract,
          color: Color(0xFFFF4D7D),
        ),
        CategoryItem(
          id: '/commercialAboutCompanyDocumentsFieldsScreen',
          title: 'Company documents',
          icon: AppAssets.icBucketPersonalDocuments,
          color: Colors.white,
        ),
        CategoryItem(
          id: '/commercialAboutWorkerFieldsScreen',
          title: 'Workers',
          icon: AppAssets.icWorker,
          color: Colors.white,
        ),
        CategoryItem(
          id: '/aboutAppointmentFieldsScreen',
          title: 'Appointments',
          icon: AppAssets.icBucketAppointments,
          color: Colors.white,
        ),
        CategoryItem(
          id: 'Invoices',
          title: 'MY Invoices',
          icon: AppAssets.icInvoice,
          color: Colors.white,
        ),
        CategoryItem(
          id: '/commercialAboutSupplierFieldsScreen',
          title: 'suppliers list',
          icon: AppAssets.icSupplier,
          color: Colors.white,
        ),
        CategoryItem(
          id: 'other',
          title: 'Others',
          icon: AppAssets.icAdd,
          color: Colors.white,
        ),
      ];
      else
      _categories = [
        CategoryItem(
          id: '/chooseContractCategoryScreen',
          title: 'CONTRACT',
          icon: AppAssets.icBucketContract,
          color: Color(0xFFFF4D7D),
        ),
        CategoryItem(
          id: '/chooseWarrantyCategoryScreen',
          title: 'WARRANTIES',
          icon: AppAssets.icBucketWarranties,
          color: Colors.white,
        ),
        CategoryItem(
          id: 'insurance',
          title: 'INSURANCE',
          icon: AppAssets.icBucketInsurance,
          color: Colors.white,
        ),
        CategoryItem(
          id: 'personal_doc',
          title: 'PERSONAL DOC',
          icon: AppAssets.icBucketPersonalDocuments,
          color: Colors.white,
        ),
        CategoryItem(
          id: '/aboutTripFieldsScreen',
          title: 'MY TRIPS',
          icon: AppAssets.icBucketMyTrips,
          color: Colors.white,
        ),
        CategoryItem(
          id: '/aboutAppointmentFieldsScreen',
          title: 'MY APPOINTMENTS',
          icon: AppAssets.icBucketAppointments,
          color: Colors.white,
        ),
        CategoryItem(
          id: '/aboutMedicineFieldsScreen',
          title: 'MY MEDICINE',
          icon: AppAssets.icBucketMedicine,
          color: Colors.white,
        ),
      ] ;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _documentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundColorWidget(
      colors: [Color(0XFFF5F5F5), Color(0XFFBDEBF5)],

      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),

                      Container(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        width: Get.width,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.c34362D),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            ImageView(path: AppAssets.icFolder, width: 24),
                            Text('New Bucket', style: w700_18p()),
                          ],
                        ),
                      ),

                      SizedBox(height: 20),
                      // Add Bucket Title
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Add Bucket', style: w700_28p()),

                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0X0D000000),
                              shape: BoxShape.circle,
                            ),
                            child: Row(
                              children: [
                                Text('1', style: w700_18p()),
                                Text('/3', style: w400_14p()),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      // Subtitle
                      Text('Add a Bucket to manage', style: w400_14p()),

                      SizedBox(height: 15),

                      CustomTextField(
                        label: 'Enter a Name',
                        transparent: false,
                        isRequired: true,
                        hint: "Enter Bucket’s Name",
                      ),
                      SizedBox(height: 15),
                      CustomTextField(
                        label: 'Informations about the Bucket',
                        transparent: false,
                        isRequired: true,
                        maxLines: 4,
                        hint: "Describe the Bucket in few words...",
                      ),
                      SizedBox(height: 15),

                      Divider(color: Color(0X0D000000), height: 1),
                      SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'What do you want to add to this Bucket?',
                              style: w400_14p(),
                              maxLines: 2,
                            ),
                          ),
                          SizedBox(width: 8),
                          if(!MyApp.isCommercial)
                          TextButton.icon(
                            onPressed: () {
                              Get.bottomSheet(
                                CategoryNameSheet(),
                                isScrollControlled: true,
                              );
                            },
                            icon: ImageView(path: AppAssets.icAdd, width: 18),
                            label: Text('Add New Category', style: w400_14p()),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.black87,

                              backgroundColor: Color(0X0D000000),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      // What do you want to add to this Bucket?

                      // Category Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.8,
                        ),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          final isSelected = _selectedCategory == category.id;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedCategory = category.id;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.only(left: 20),
                              alignment: AlignmentDirectional.centerStart,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColor.cFA3A63
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  ImageView(
                                    path: category.icon,
                                    width: 24,
                                    color: isSelected ? Colors.white : null,
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    category.title.toUpperCase(),
                                    style: w700_18p(
                                      color: isSelected
                                          ? Colors.white
                                          : AppColor.c34362D,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        label:MyApp.isCommercial?'Upload the contract': 'Enter a document',
                        hint:MyApp.isCommercial?'Upload the file (PDF, Jpeg, Docx, RTF, Wps, Xsl...)': "Upload the file (PDF, Word...)",
                        isRequired: MyApp.isCommercial,
                        suffixIcon: ImageView(
                          path: AppAssets.icUpload,
                          width: 24,
                        ),
                      ),

                      SizedBox(height: 15),

                      // Next Button
                      AppButton.gradient(
                        text: 'Next'.toUpperCase(),
                        onPressed: () {
                          Get.toNamed(_selectedCategory);
                        },
                        textStyle: w400_14p(color: Colors.white),
                      ),

                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          // Profile Image
          BackButton(),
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
}

class CategoryItem {
  final String id;
  final String title;
  final String icon;
  final Color color;

  CategoryItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });
}
