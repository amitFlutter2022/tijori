import 'package:flutter/cupertino.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:tijori/screens/account_created/account_created_screen.dart';
import 'package:tijori/screens/add_bucket/add_bucket_screen.dart';
import 'package:tijori/screens/add_bucket/add_category/category_form_screen.dart';
import 'package:tijori/screens/add_bucket/appointment_bucket/about_appointment_fields_screen.dart';
import 'package:tijori/screens/add_bucket/medicine_bucket/about_medicine_fields_screen.dart';
import 'package:tijori/screens/add_bucket/warranty_bucket/about_warranty_fields_screen.dart';
import 'package:tijori/screens/add_bucket/warranty_bucket/choose_warranty_category_screen.dart';
import 'package:tijori/screens/contract_detail/contract_details_screen.dart';
import 'package:tijori/screens/forgot_password/forgot_password_screen.dart';
import 'package:tijori/screens/login/login_screen.dart';
import 'package:tijori/screens/onboarding/onboarding_screen.dart';
import 'package:tijori/screens/password_changed/password_changed_screen.dart';
import 'package:tijori/screens/register/commercial/commercial_register_screen1.dart';
 import 'package:tijori/screens/settings_screen/commercial_settings_screen.dart';
import 'package:tijori/screens/settings_screen/settings_screen.dart';
import 'package:tijori/screens/welcome/welcome_screen.dart';

import '../screens/add_bucket/company_documents_bucket/commercial_about_company_fields_screen.dart';
import '../screens/add_bucket/contract_bucket/about_contract_fields_screen.dart';
import '../screens/add_bucket/contract_bucket/choose_contract_category_screen.dart';
import '../screens/add_bucket/contract_bucket/commercial_about_contract_fields_screen.dart';
import '../screens/add_bucket/contract_bucket/documents_contract_fields_screen.dart';
import '../screens/add_bucket/supplier_bucket/commercial_about_supplier_fields_screen.dart';
import '../screens/add_bucket/trip_bucket/about_trip_fields_screen.dart';
import '../screens/add_bucket/worker_bucket/commercial_about_worker_fields_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/otp/otp_screen.dart';
import '../screens/register/commercial/commercial_register_screen2.dart';
import '../screens/register/personal/personal_register_screen.dart';
import '../screens/splash/splash_screen.dart';
import 'route_strings.dart';

class Routes {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final pages = [
    GetPage(name: RouteStrings.splashScreen, page: () => SplashScreen()),
    GetPage(
      name: RouteStrings.onboardingScreen,
      page: () => OnboardingScreen(),
    ),
    GetPage(
      name: RouteStrings.personalRegisterScreen,
      page: () => PersonalRegisterScreen(),
    ),

    GetPage(
      name: RouteStrings.commercialRegisterScreen1,
      page: () => CommercialRegisterScreen1(),
    ),

    GetPage(
      name: RouteStrings.commercialRegisterScreen2,
      page: () => CommercialRegisterScreen2(),
    ),

    GetPage(name: RouteStrings.welcomeScreen, page: () => WelcomeScreen()),
    GetPage(name: RouteStrings.signINScreen, page: () => LoginScreen()),
    GetPage(name: RouteStrings.otpScreen, page: () => OtpScreen()),
    GetPage(
      name: RouteStrings.accountCreatedScreen,
      page: () => AccountCreatedScreen(),
    ),
    GetPage(
      name: RouteStrings.forgotPasswordScreen,
      page: () => ForgotPasswordScreen(),
    ),
    GetPage(
      name: RouteStrings.passwordChangedScreen,
      page: () => PasswordChangedScreen(),
    ),
    GetPage(name: RouteStrings.dashboardScreen, page: () => DashboardScreen()),
    GetPage(
      name: RouteStrings.contractDetailScreen,
      page: () => ContractDetailScreen(),
    ),
    GetPage(name: RouteStrings.addBucketScreen, page: () => AddBucketScreen()),
    GetPage(
      name: RouteStrings.chooseContractCategoryScreen,
      page: () => ChooseContractCategoryScreen(),
    ),
    GetPage(
      name: RouteStrings.chooseWarrantyCategoryScreen,
      page: () => ChooseWarrantyCategoryScreen(),
    ),
    GetPage(
      name: RouteStrings.aboutContractFieldsScreen,
      page: () => AboutContractFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.contractDocumentsFieldsScreen,
      page: () => DocumentsContractFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.aboutWarrantyFieldsScreen,
      page: () => AboutWarrantyFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.aboutTripFieldsScreen,
      page: () => AboutTripFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.aboutMedicineFieldsScreen,
      page: () => AboutMedicineFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.aboutAppointmentFieldsScreen,
      page: () => AboutAppointmentFieldsScreen(),
    ),

    GetPage(
      name: RouteStrings.categoryFormScreen,
      page: () => CategoryFormScreen(),
    ),

    GetPage(name: RouteStrings.settingsScreen, page: () => SettingsScreen()),
    GetPage(
      name: RouteStrings.commercialAboutContractFieldsScreen,
      page: () => CommercialAboutContractFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.commercialAboutWorkerFieldsScreen,
      page: () => CommercialAboutWorkerFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.commercialAboutSupplierFieldsScreen,
      page: () => CommercialAboutSupplierFieldsScreen(),
    ),
    GetPage(
      name: RouteStrings.commercialAboutCompanyDocumentsFieldsScreen,
      page: () => CommercialAboutCompanyDocumentsFieldsScreen(),
    ),

    GetPage(
      name: RouteStrings.commercialSettingsScreen,
      page: () => CommercialSettingsScreen(),
    ),
  ];
}
