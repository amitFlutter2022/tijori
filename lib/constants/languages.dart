import 'package:get/get_navigation/src/root/internacionalization.dart';

class Languages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          /// Common
          "kSuccess": "Success",
          "kError": "Error",
          "kEmail": "Email",
          "kPassword": "Password",

          /// Login Screen
          "kSignIn": "Sign In",
          "kPhoneNumberOrEmail": "Phone Number or Email",
          "kEnterYourPhoneNumberOrEmail": "Enter your Phone number or Email",
          "kIForgotMyPassword": "I forgot my password",
          "kIDontHaveAnAccount": "I don't have an account. ",
          "kCreateAnAccount": "Create an Account",
          "kOrUseSocialMediaAccountToSignIn":
              "Or use social media account to Sign In",
          "kApple": "APPLE",
          "kGoogle": "GOOGLE",
          "kSignInButton": "SIGN IN",

          /// Registration Screen
          "kCreateAnAccountTitle": "Create an Account",
          "kIAlreadyHaveAnAccount": "I already have an account. ",
          "kFullName": "Full Name",
          "kEnterFullName": "Enter Full Name",
          "kPhoneNumber": "Phone Number",
          "kEgUserAtDomainCom": "E.g.: User@domain.com",
          "kConfirmPasswordLabel": "Confirm Password",
          "kStarStarStarStarStarStar": "******",
          "kIHaveReadAndAcceptThe": "I have read and accept the ",
          "kTermsAndConditionsDot": "terms and conditions.",
          "kRegister": "REGISTER",
          "kOrUseSocialMediaAccountToSignUp":
              "Or use social media account to Sign Up",

          /// Validation Messages - Login
          "kPleaseEnterPhoneNumberOrEmail":
              "Please enter Phone Number or Email",
          "kPleaseEnterAValidEmailOrPhone":
              "Please enter a valid email or phone number",

          "kPleaseEnterAPassword": "Please enter a password",
          "kPasswordMustBeAtLeast6Characters":
              "Password must be at least 6 characters",

          /// Validation Messages - Registration
          "kPleaseEnterYourFullName": "Please enter your full name",
          "kFullNameMustBeAtLeast2Characters":
              "Full name must be at least 2 characters",
          "kPleaseEnterYourPhoneNumber": "Please enter your phone number",
          "kPhoneNumberMustBeExactly8Digits":
              "Phone number must be exactly 8 digits",
          "kPleaseEnterYourEmailAddress": "Please enter your email",
          "kPleaseEnterAValidEmailAddress": "Please enter a valid email",
          "kPasswordShouldNotContainSpaces":
              "Password should not contain spaces",
          "kPasswordMustBeAtLeast8Characters":
              "Password must be at least 8 characters",
          "kPasswordMustContain1Uppercase":
              "Password must contain at least 1 uppercase letter",
          "kPasswordMustContain1Lowercase":
              "Password must contain at least 1 lowercase letter",
          "kPasswordMustContain1Number":
              "Password must contain at least 1 number",
          "kPasswordMustContain1SpecialChar":
              "Password must contain at least 1 special character",
          "kPleaseConfirmYourPassword": "Please confirm your password",
          "kPasswordsDoNotMatch": "Passwords do not match",

          /// Success/Error Messages
          "kLoginSuccessful": "Login successful",
          "kLoginFailed": "Login failed",
          "kRegistrationSuccessful": "Registration successful",
          "kRegistrationFailed": "Registration failed",
          "kTermsRequired": "Terms Required",
          "kPleaseAcceptTermsAndConditions":
              "Please accept the terms and conditions",
          "kAnUnexpectedErrorOccurred": "An unexpected error occurred",

          /// Language Selection
          "kSelectLanguage": "Select Language",
          "kLanguageChangedSuccessfully": "Language changed successfully",
          "kFailedToChangeLanguage": "Failed to change language",

          /// OTP Screen
          "kOTP": "OTP",
          "kWeSentAOneTimePassword": "We sent a One Time Password",
          "kTo": "to",
          "kVerify": "VERIFY",
          "kIDontHaveMyPhoneRightNow": "I don't have my phone right now",
          "kICantGetAccessToMyEmailRightNow": "I can't get access to my email box right now",
          "kSendOTPByEmail": "Send OTP by email",
          "kSendOTPByPhone": "SEND OTP BY PHONE",
          "kEnterValidOTP": "Please enter a valid 4-digit OTP",
          "kOTPVerifiedSuccessfully": "OTP verified successfully",
          "kVerificationFailed": "Verification failed",
          "kOTPSentSuccessfully": "OTP sent successfully",
          "kFailedToSendOTP": "Failed to send OTP",
          "kEmailNotAvailable": "Email address not available",
          "kPhoneNotAvailable": "Phone number not available",
        },
        'ar_SA': {
          /// Common
          "kSuccess": "نجح",
          "kError": "خطأ",
          "kEmail": "البريد الإلكتروني",
          "kPassword": "كلمة المرور",

          /// Login Screen
          "kSignIn": "تسجيل الدخول",
          "kPhoneNumberOrEmail": "رقم الهاتف أو البريد الإلكتروني",
          "kEnterYourPhoneNumberOrEmail":
              "أدخل رقم هاتفك أو بريدك الإلكتروني",
          "kIForgotMyPassword": "نسيت كلمة المرور",
          "kIDontHaveAnAccount": "ليس لدي حساب. ",
          "kCreateAnAccount": "إنشاء حساب",
          "kOrUseSocialMediaAccountToSignIn":
              "أو استخدم حساب وسائل التواصل الاجتماعي لتسجيل الدخول",
          "kApple": "آبل",
          "kGoogle": "جوجل",
          "kSignInButton": "تسجيل الدخول",

          /// Registration Screen
          "kCreateAnAccountTitle": "إنشاء حساب",
          "kIAlreadyHaveAnAccount": "لدي حساب بالفعل. ",
          "kFullName": "الاسم الكامل",
          "kEnterFullName": "أدخل الاسم الكامل",
          "kPhoneNumber": "رقم الهاتف",
          "kEgUserAtDomainCom": "مثال: User@domain.com",
          "kConfirmPasswordLabel": "تأكيد كلمة المرور",
          "kStarStarStarStarStarStar": "******",
          "kIHaveReadAndAcceptThe": "لقد قرأت وأوافق على ",
          "kTermsAndConditionsDot": "الشروط والأحكام.",
          "kRegister": "تسجيل",
          "kOrUseSocialMediaAccountToSignUp":
              "أو استخدم حساب وسائل التواصل الاجتماعي للتسجيل",

          /// Validation Messages - Login
          "kPleaseEnterPhoneNumberOrEmail":
              "يرجى إدخال رقم الهاتف أو البريد الإلكتروني",
          "kPleaseEnterAValidEmailOrPhone":
              "يرجى إدخال بريد إلكتروني أو رقم هاتف صحيح",

          "kPleaseEnterAPassword": "يرجى إدخال كلمة المرور",
          "kPasswordMustBeAtLeast6Characters":
              "كلمة المرور يجب أن تكون 6 أحرف على الأقل",

          /// Validation Messages - Registration
          "kPleaseEnterYourFullName": "يرجى إدخال اسمك الكامل",
          "kFullNameMustBeAtLeast2Characters":
              "الاسم الكامل يجب أن يكون حرفين على الأقل",
          "kPleaseEnterYourPhoneNumber": "يرجى إدخال رقم هاتفك",
          "kPhoneNumberMustBeExactly8Digits":
              "رقم الهاتف يجب أن يكون 8 أرقام بالضبط",
          "kPleaseEnterYourEmailAddress": "يرجى إدخال بريدك الإلكتروني",
          "kPleaseEnterAValidEmailAddress": "يرجى إدخال بريد إلكتروني صحيح",
          "kPasswordShouldNotContainSpaces":
              "كلمة المرور يجب ألا تحتوي على مسافات",
          "kPasswordMustBeAtLeast8Characters":
              "كلمة المرور يجب أن تكون 8 أحرف على الأقل",
          "kPasswordMustContain1Uppercase":
              "كلمة المرور يجب أن تحتوي على حرف كبير واحد على الأقل",
          "kPasswordMustContain1Lowercase":
              "كلمة المرور يجب أن تحتوي على حرف صغير واحد على الأقل",
          "kPasswordMustContain1Number":
              "كلمة المرور يجب أن تحتوي على رقم واحد على الأقل",
          "kPasswordMustContain1SpecialChar":
              "كلمة المرور يجب أن تحتوي على رمز خاص واحد على الأقل",
          "kPleaseConfirmYourPassword": "يرجى تأكيد كلمة المرور",
          "kPasswordsDoNotMatch": "كلمات المرور غير متطابقة",

          /// Success/Error Messages
          "kLoginSuccessful": "تم تسجيل الدخول بنجاح",
          "kLoginFailed": "فشل تسجيل الدخول",
          "kRegistrationSuccessful": "تم التسجيل بنجاح",
          "kRegistrationFailed": "فشل التسجيل",
          "kTermsRequired": "الشروط مطلوبة",
          "kPleaseAcceptTermsAndConditions": "يرجى قبول الشروط والأحكام",
          "kAnUnexpectedErrorOccurred": "حدث خطأ غير متوقع",

          /// Language Selection
          "kSelectLanguage": "اختر اللغة",
          "kLanguageChangedSuccessfully": "تم تغيير اللغة بنجاح",
          "kFailedToChangeLanguage": "فشل تغيير اللغة",

          /// OTP Screen
          "kOTP": "رمز التحقق",
          "kWeSentAOneTimePassword": "لقد أرسلنا رمز التحقق لمرة واحدة",
          "kTo": "إلى",
          "kVerify": "تحقق",
          "kIDontHaveMyPhoneRightNow": "ليس لدي هاتفي في الوقت الحالي",
          "kICantGetAccessToMyEmailRightNow": "لا يمكنني الوصول إلى بريدي الإلكتروني في الوقت الحالي",
          "kSendOTPByEmail": "إرسال رمز التحقق عبر البريد الإلكتروني",
          "kSendOTPByPhone": "إرسال رمز التحقق عبر الهاتف",
          "kEnterValidOTP": "يرجى إدخال رمز تحقق صحيح مكون من 4 أرقام",
          "kOTPVerifiedSuccessfully": "تم التحقق من الرمز بنجاح",
          "kVerificationFailed": "فشل التحقق",
          "kOTPSentSuccessfully": "تم إرسال رمز التحقق بنجاح",
          "kFailedToSendOTP": "فشل إرسال رمز التحقق",
          "kEmailNotAvailable": "عنوان البريد الإلكتروني غير متوفر",
          "kPhoneNotAvailable": "رقم الهاتف غير متوفر",
        },
      };
}
