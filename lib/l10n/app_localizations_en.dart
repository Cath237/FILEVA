// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appSlogan => 'The thread of your ideas, the art of your craft.';

  @override
  String get sloganLine1 => 'The thread of your ideas,';

  @override
  String get sloganLine2 => 'the art of your craft.';

  @override
  String get onbNext => 'Next';

  @override
  String get onbStart => 'Get started';

  @override
  String get onbWelcomeTitle => 'Welcome to FILÉVA';

  @override
  String get onbWelcomeBody =>
      'Your smart ally to run your sewing workshop with ease.';

  @override
  String get onbMeasureTitle => 'Take measurements your way';

  @override
  String get onbMeasureBody =>
      'Create your own measurement sheets with your own terms, abbreviations and symbols.';

  @override
  String get onbMeasureCardTitle => 'Women’s dress';

  @override
  String get onbMeasureRow1 => 'Back width (BW)';

  @override
  String get onbMeasureRow2 => 'Bust (BU)';

  @override
  String get onbMeasureRow3 => 'Waist (WA)';

  @override
  String get onbMeasureRow4 => 'Hips (HI)';

  @override
  String get onbMeasureRow5 => 'Dress length (DL)';

  @override
  String get onbFeature1 => 'Customize your designs';

  @override
  String get onbFeature2 => 'Women, Men and Children';

  @override
  String get onbFeature3 => 'Work with precision';

  @override
  String get onbPlanTitle => 'Organize your workshop efficiently';

  @override
  String get onbPlanBody =>
      'Plan your orders, get reminders and track your payments.';

  @override
  String get calendarMonthYear => 'December 2026';

  @override
  String get calendarWeekdays => 'Mon,Tue,Wed,Thu,Fri,Sat,Sun';

  @override
  String get onbFittingTitle => 'Fitting reminder';

  @override
  String get onbFittingSubtitle => 'Mrs. Assatou – Long dress';

  @override
  String get onbToday => 'Today';

  @override
  String get onbDeliveryTitle => 'Scheduled delivery';

  @override
  String get onbDeliverySubtitle => 'Mr. Pierre – Boubou';

  @override
  String get onbDeliveryDate => '12/12/2026';

  @override
  String get onbStat1 => 'Track your income';

  @override
  String get onbStat2 => 'Retain your clients';

  @override
  String get onbStat3 => 'Boost your business';

  @override
  String get authTabSignIn => 'Sign in';

  @override
  String get authTabSignUp => 'Create account';

  @override
  String get authWelcomeBack => 'Welcome back!';

  @override
  String get authWelcomeWorkshop => 'Welcome to your workshop';

  @override
  String get authMethodPhone => 'Phone';

  @override
  String get authMethodEmail => 'Email';

  @override
  String get authPhoneLabel => 'Phone number';

  @override
  String get authGetCode => 'Get the code';

  @override
  String get authEmailLabel => 'Email address';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authSignInButton => 'Sign in';

  @override
  String get authOr => 'or';

  @override
  String get authGoogle => 'Continue with Google';

  @override
  String get authNoAccount => 'No account yet?';

  @override
  String get authHaveAccount => 'Already have an account?';

  @override
  String get authFullNameLabel => 'Full name';

  @override
  String get authTermsPrefix => 'I accept the ';

  @override
  String get authTermsLink1 => 'terms of use';

  @override
  String get authTermsAnd => ' and the ';

  @override
  String get authTermsLink2 => 'privacy policy';

  @override
  String get authCreateButton => 'Create my account';

  @override
  String get authStrengthWeak => 'Weak';

  @override
  String get authStrengthMedium => 'Fair';

  @override
  String get authStrengthStrong => 'Strong';

  @override
  String get authOfflineBanner =>
      'You are offline. An internet connection is needed to sign in the first time.';

  @override
  String get authHintName => 'E.g. Awa Mballa';

  @override
  String get authHintPhone => '6 12 34 56 78';

  @override
  String get authHintEmail => 'name@example.com';

  @override
  String get authHintPassword => 'At least 8 characters';

  @override
  String get countryPickerTitle => 'Choose country code';

  @override
  String get otpTitle => 'Enter the code you received';

  @override
  String otpSentTo(String phone) {
    return 'Code sent to $phone';
  }

  @override
  String get otpChangeNumber => 'Change number';

  @override
  String get otpResend => 'Resend code';

  @override
  String otpResendIn(int seconds) {
    return 'Resend code in $seconds s';
  }

  @override
  String get forgotTitle => 'Forgot password';

  @override
  String get forgotBody =>
      'Enter your email address: we will send you a link to choose a new password.';

  @override
  String get forgotSend => 'Send reset link';

  @override
  String get forgotSentTitle => 'Check your inbox';

  @override
  String forgotSentBody(String email) {
    return 'A reset link was sent to $email.';
  }

  @override
  String get forgotBack => 'Back to sign in';

  @override
  String get errPhoneInvalid =>
      'This number doesn’t look valid. Check the country code and the number.';

  @override
  String get errOtpWrong => 'Wrong code. Try again or request a new one.';

  @override
  String get errEmailInvalid => 'This email address isn’t valid.';

  @override
  String get errPasswordShort =>
      'The password must be at least 8 characters long.';

  @override
  String get errCredentials => 'Incorrect email or password.';

  @override
  String get errAccountExists =>
      'An account already exists with these details. Do you want to sign in?';

  @override
  String get errTooMany => 'Too many attempts. Try again in a few minutes.';

  @override
  String get errOffline =>
      'An internet connection is needed to sign in the first time.';

  @override
  String get errUnknown => 'Something went wrong. Please try again.';

  @override
  String get errNameShort => 'Enter your name.';

  @override
  String get postAuthTitle => 'Account ready';

  @override
  String get postAuthBody =>
      'Setting up your workshop (name, logo, address) comes in the next step.';

  @override
  String get profileTitle => 'Set up your workshop';

  @override
  String get profileSubtitle =>
      'This information will appear on your receipts and documents. You can change it at any time.';

  @override
  String get profileLogoGallery => 'Choose from gallery';

  @override
  String get profileLogoCamera => 'Take a photo';

  @override
  String get profileLogoRemove => 'Remove logo';

  @override
  String get profileLogoHint => 'Workshop logo or photo';

  @override
  String get profileOwnerLabel => 'Your name';

  @override
  String get profileWorkshopLabel => 'Workshop name';

  @override
  String get profileWorkshopHint => 'E.g. Awa Couture Workshop';

  @override
  String get profilePhoneLabel => 'Business phone (optional)';

  @override
  String get profilePhoneHint => '+237 6 12 34 56 78';

  @override
  String get profileAddressLabel => 'Workshop address (optional)';

  @override
  String get profileAddressHint => 'Neighborhood, city';

  @override
  String get profileSave => 'Save and continue';

  @override
  String get profileSaveEdit => 'Save';

  @override
  String get errWorkshopNameShort => 'Enter your workshop name.';

  @override
  String get errImagePick => 'Couldn’t load the image. Please try again.';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeTabCalendar => 'Calendar';

  @override
  String get homeTabMeasures => 'Measures';

  @override
  String get homeTabDashboard => 'Dashboard';

  @override
  String get homeTabSettings => 'Settings';

  @override
  String get comingSoonBadge => 'Coming soon';

  @override
  String get comingSoonCalendar =>
      'Your orders, fittings and deliveries will appear here.';

  @override
  String get comingSoonMeasures =>
      'Your custom measurement templates will appear here.';

  @override
  String get comingSoonDashboard => 'Your statistics will appear here.';

  @override
  String get settingsMyProfile => 'My profile';

  @override
  String get settingsEditProfile => 'Edit profile';

  @override
  String get settingsSignOut => 'Sign out';

  @override
  String get settingsSignOutTitle => 'Sign out?';

  @override
  String get settingsSignOutBody =>
      'You will need to sign in again to access your workshop.';

  @override
  String get cancel => 'Cancel';

  @override
  String get headerOnline => 'Online';

  @override
  String get headerOffline => 'Offline';

  @override
  String get monthNames =>
      'january,february,march,april,may,june,july,august,september,october,november,december';

  @override
  String get weekdayNamesLong =>
      'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday';

  @override
  String dateFormatLong(String weekday, int day, String month, int year) {
    return '$weekday, $month $day, $year';
  }

  @override
  String get eventTypeOrder => 'Order';

  @override
  String get eventTypeFitting => 'Fitting';

  @override
  String get eventTypeDelivery => 'Delivery';

  @override
  String get calStatToday => 'Today';

  @override
  String get calStatWeek => 'This week';

  @override
  String get calStatDeliveries => 'To deliver';

  @override
  String calEventsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events',
      one: '1 event',
      zero: 'No events',
    );
    return '$_temp0';
  }

  @override
  String get calNoEvents => 'No events this day';

  @override
  String get calNoEventsHint =>
      'Tap “New order” to plan an order, a fitting or a delivery.';

  @override
  String get calNewOrder => 'New order';

  @override
  String get calSoon => 'Order creation is coming soon.';

  @override
  String get calDemoBadge => 'Sample data: your real orders will appear here.';
}
