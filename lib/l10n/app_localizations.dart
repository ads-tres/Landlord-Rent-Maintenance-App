import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Kiray'**
  String get appName;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in with your phone'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We will send you a 6-digit code by SMS.'**
  String get loginSubtitle;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'09XX XXX XXX'**
  String get phoneHint;

  /// No description provided for @phoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an Ethiopian mobile number, for example 0911 234 567.'**
  String get phoneInvalid;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCode;

  /// No description provided for @codeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get codeTitle;

  /// No description provided for @codeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a code to {phone}.'**
  String codeSentTo(String phone);

  /// No description provided for @codeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get codeLabel;

  /// No description provided for @codeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code.'**
  String get codeInvalid;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get verify;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get resendCode;

  /// No description provided for @changeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get changeNumber;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navDashboard;

  /// No description provided for @navProperties.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get navProperties;

  /// No description provided for @navTenants.
  ///
  /// In en, this message translates to:
  /// **'Tenants'**
  String get navTenants;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @dashboardWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String dashboardWelcome(String name);

  /// No description provided for @dashboardWelcomeNoName.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get dashboardWelcomeNoName;

  /// No description provided for @dashboardVacant.
  ///
  /// In en, this message translates to:
  /// **'Vacant'**
  String get dashboardVacant;

  /// No description provided for @propertiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No properties yet. Add your compound or building to start.'**
  String get propertiesEmpty;

  /// No description provided for @addProperty.
  ///
  /// In en, this message translates to:
  /// **'Add property'**
  String get addProperty;

  /// No description provided for @propertyName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get propertyName;

  /// No description provided for @propertyNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bole compound'**
  String get propertyNameHint;

  /// No description provided for @subCity.
  ///
  /// In en, this message translates to:
  /// **'Sub-city'**
  String get subCity;

  /// No description provided for @woreda.
  ///
  /// In en, this message translates to:
  /// **'Woreda'**
  String get woreda;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @unitsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No units} =1{1 unit} other{{count} units}}'**
  String unitsCount(int count);

  /// No description provided for @vacantCount.
  ///
  /// In en, this message translates to:
  /// **'{count} vacant'**
  String vacantCount(int count);

  /// No description provided for @unitsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No units yet. Add the rooms or apartments you rent out.'**
  String get unitsEmpty;

  /// No description provided for @addUnit.
  ///
  /// In en, this message translates to:
  /// **'Add unit'**
  String get addUnit;

  /// No description provided for @unitLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get unitLabel;

  /// No description provided for @unitLabelHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Room 3 or Apt 2B'**
  String get unitLabelHint;

  /// No description provided for @bedrooms.
  ///
  /// In en, this message translates to:
  /// **'Bedrooms'**
  String get bedrooms;

  /// No description provided for @statusVacant.
  ///
  /// In en, this message translates to:
  /// **'Vacant'**
  String get statusVacant;

  /// No description provided for @tenantsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tenants yet.'**
  String get tenantsEmpty;

  /// No description provided for @addTenant.
  ///
  /// In en, this message translates to:
  /// **'Add tenant'**
  String get addTenant;

  /// No description provided for @searchTenants.
  ///
  /// In en, this message translates to:
  /// **'Search by name or phone'**
  String get searchTenants;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @idNumber.
  ///
  /// In en, this message translates to:
  /// **'ID number (optional)'**
  String get idNumber;

  /// No description provided for @idNumberHelp.
  ///
  /// In en, this message translates to:
  /// **'Only if the lease form needs it.'**
  String get idNumberHelp;

  /// No description provided for @privacyNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get privacyNoticeTitle;

  /// No description provided for @privacyNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'Tell the tenant: \"Your name, phone and lease details are stored to keep rent records. The data is stored in Ethiopia and seen by the owners of the home and their caretaker. Messages go by SMS, or by Telegram if you choose it. You can ask for a copy, a correction, or removal after the lease ends.\"'**
  String get privacyNoticeBody;

  /// No description provided for @privacyNoticeConfirm.
  ///
  /// In en, this message translates to:
  /// **'I have told the tenant about this notice'**
  String get privacyNoticeConfirm;

  /// No description provided for @privacyNoticeRequired.
  ///
  /// In en, this message translates to:
  /// **'Confirm that the tenant was told about the privacy notice.'**
  String get privacyNoticeRequired;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get genericError;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get networkError;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @calendarEthiopian.
  ///
  /// In en, this message translates to:
  /// **'Ethiopian'**
  String get calendarEthiopian;

  /// No description provided for @calendarGregorian.
  ///
  /// In en, this message translates to:
  /// **'Gregorian'**
  String get calendarGregorian;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @disclaimer.
  ///
  /// In en, this message translates to:
  /// **'A record-keeping tool, not legal or tax advice.'**
  String get disclaimer;

  /// No description provided for @navRent.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get navRent;

  /// No description provided for @addLease.
  ///
  /// In en, this message translates to:
  /// **'Create lease'**
  String get addLease;

  /// No description provided for @leaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Lease'**
  String get leaseTitle;

  /// No description provided for @leaseFor.
  ///
  /// In en, this message translates to:
  /// **'Lease for {unit}'**
  String leaseFor(String unit);

  /// No description provided for @tenant.
  ///
  /// In en, this message translates to:
  /// **'Tenant'**
  String get tenant;

  /// No description provided for @selectTenant.
  ///
  /// In en, this message translates to:
  /// **'Choose a tenant'**
  String get selectTenant;

  /// No description provided for @newTenant.
  ///
  /// In en, this message translates to:
  /// **'New tenant'**
  String get newTenant;

  /// No description provided for @noTenantsYet.
  ///
  /// In en, this message translates to:
  /// **'No tenants yet. Add the tenant first.'**
  String get noTenantsYet;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get endDate;

  /// No description provided for @endDateHelp.
  ///
  /// In en, this message translates to:
  /// **'Leases run at least {years} years (Addis directive).'**
  String endDateHelp(int years);

  /// No description provided for @endDateTooEarly.
  ///
  /// In en, this message translates to:
  /// **'The end date must be {date} or later.'**
  String endDateTooEarly(String date);

  /// No description provided for @monthlyRent.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent (Br)'**
  String get monthlyRent;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit (Br)'**
  String get deposit;

  /// No description provided for @depositTooHigh.
  ///
  /// In en, this message translates to:
  /// **'The deposit can be at most {max}.'**
  String depositTooHigh(String max);

  /// No description provided for @cashNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Rent paid on this date can\'t be in cash.'**
  String get cashNotAllowed;

  /// No description provided for @dueDay.
  ///
  /// In en, this message translates to:
  /// **'Rent due on day'**
  String get dueDay;

  /// No description provided for @dueDayHelp.
  ///
  /// In en, this message translates to:
  /// **'Day of the month rent is due.'**
  String get dueDayHelp;

  /// No description provided for @dueDayGregorian.
  ///
  /// In en, this message translates to:
  /// **'Day of the Gregorian month. For example, {date}.'**
  String dueDayGregorian(String date);

  /// No description provided for @dueDayValue.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of the Gregorian month (next: {date})'**
  String dueDayValue(int day, String date);

  /// No description provided for @conditionNotes.
  ///
  /// In en, this message translates to:
  /// **'Property condition'**
  String get conditionNotes;

  /// No description provided for @conditionNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Walls, floors, fixtures, meters, keys handed over…'**
  String get conditionNotesHint;

  /// No description provided for @registeredOn.
  ///
  /// In en, this message translates to:
  /// **'Registered with the woreda on'**
  String get registeredOn;

  /// No description provided for @notRegistered.
  ///
  /// In en, this message translates to:
  /// **'Not registered yet'**
  String get notRegistered;

  /// No description provided for @amountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount in birr.'**
  String get amountInvalid;

  /// No description provided for @leaseActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get leaseActive;

  /// No description provided for @leaseEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get leaseEnded;

  /// No description provided for @leaseDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get leaseDraft;

  /// No description provided for @endsIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Ends today} =1{Ends tomorrow} other{Ends in {days} days}}'**
  String endsIn(int days);

  /// No description provided for @endedOn.
  ///
  /// In en, this message translates to:
  /// **'Ended on {date}'**
  String endedOn(String date);

  /// No description provided for @missingLeaseFields.
  ///
  /// In en, this message translates to:
  /// **'Missing for the directive: {fields}'**
  String missingLeaseFields(String fields);

  /// No description provided for @missingLandlordName.
  ///
  /// In en, this message translates to:
  /// **'your name (Settings)'**
  String get missingLandlordName;

  /// No description provided for @missingTenantAddress.
  ///
  /// In en, this message translates to:
  /// **'tenant address'**
  String get missingTenantAddress;

  /// No description provided for @missingConditionNotes.
  ///
  /// In en, this message translates to:
  /// **'property condition'**
  String get missingConditionNotes;

  /// No description provided for @balanceCharged.
  ///
  /// In en, this message translates to:
  /// **'Charged'**
  String get balanceCharged;

  /// No description provided for @balancePaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get balancePaid;

  /// No description provided for @balanceOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get balanceOutstanding;

  /// No description provided for @rentHistory.
  ///
  /// In en, this message translates to:
  /// **'Rent changes'**
  String get rentHistory;

  /// No description provided for @rentChangeLine.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} from {date} (cap {cap}%)'**
  String rentChangeLine(String from, String to, String date, String cap);

  /// No description provided for @changeRent.
  ///
  /// In en, this message translates to:
  /// **'Change rent'**
  String get changeRent;

  /// No description provided for @newRent.
  ///
  /// In en, this message translates to:
  /// **'New monthly rent (Br)'**
  String get newRent;

  /// No description provided for @effectiveDate.
  ///
  /// In en, this message translates to:
  /// **'Effective from'**
  String get effectiveDate;

  /// No description provided for @currentRent.
  ///
  /// In en, this message translates to:
  /// **'Current rent: {amount}'**
  String currentRent(String amount);

  /// No description provided for @aboveCap.
  ///
  /// In en, this message translates to:
  /// **'Above the {cap}% yearly cap. The most allowed is {max}.'**
  String aboveCap(String cap, String max);

  /// No description provided for @withinCap.
  ///
  /// In en, this message translates to:
  /// **'Increase of {percent}% (cap {cap}%).'**
  String withinCap(String percent, String cap);

  /// No description provided for @charges.
  ///
  /// In en, this message translates to:
  /// **'Rent schedule'**
  String get charges;

  /// No description provided for @chargesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No rent due for this month.'**
  String get chargesEmpty;

  /// No description provided for @statusDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get statusDue;

  /// No description provided for @statusPartial.
  ///
  /// In en, this message translates to:
  /// **'Partly paid'**
  String get statusPartial;

  /// No description provided for @statusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get statusPaid;

  /// No description provided for @statusLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get statusLate;

  /// No description provided for @daysLate.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day late} other{{days} days late}}'**
  String daysLate(int days);

  /// No description provided for @dueOn.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String dueOn(String date);

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get filterUnpaid;

  /// No description provided for @monthOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get monthOutstanding;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @logPayment.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get logPayment;

  /// No description provided for @amountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount paid (Br)'**
  String get amountPaid;

  /// No description provided for @paidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on'**
  String get paidOn;

  /// No description provided for @paymentHow.
  ///
  /// In en, this message translates to:
  /// **'How it was paid'**
  String get paymentHow;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get paymentMethod;

  /// No description provided for @methodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get methodCash;

  /// No description provided for @methodTelebirr.
  ///
  /// In en, this message translates to:
  /// **'Telebirr'**
  String get methodTelebirr;

  /// No description provided for @methodBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get methodBank;

  /// No description provided for @methodChapa.
  ///
  /// In en, this message translates to:
  /// **'Chapa'**
  String get methodChapa;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Transaction reference'**
  String get reference;

  /// No description provided for @referenceHelp.
  ///
  /// In en, this message translates to:
  /// **'From the Telebirr SMS or bank slip.'**
  String get referenceHelp;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get notes;

  /// No description provided for @quickBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance {amount}'**
  String quickBalance(String amount);

  /// No description provided for @quickMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String quickMonths(int count);

  /// No description provided for @paymentSaved.
  ///
  /// In en, this message translates to:
  /// **'Payment saved'**
  String get paymentSaved;

  /// No description provided for @receiptNumber.
  ///
  /// In en, this message translates to:
  /// **'Receipt {number}'**
  String receiptNumber(String number);

  /// No description provided for @smsQueued.
  ///
  /// In en, this message translates to:
  /// **'SMS receipt sent to the tenant.'**
  String get smsQueued;

  /// No description provided for @shareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share receipt link'**
  String get shareReceipt;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @paymentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No payments recorded yet.'**
  String get paymentsEmpty;

  /// No description provided for @removePayment.
  ///
  /// In en, this message translates to:
  /// **'Remove payment'**
  String get removePayment;

  /// No description provided for @removePaymentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this payment of {amount}? The months it covered become unpaid again.'**
  String removePaymentConfirm(String amount);

  /// No description provided for @dashboardCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected this month'**
  String get dashboardCollected;

  /// No description provided for @dashboardOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get dashboardOutstanding;

  /// No description provided for @dashboardLateTenants.
  ///
  /// In en, this message translates to:
  /// **'Late tenants'**
  String get dashboardLateTenants;

  /// No description provided for @dashboardOpenRepairs.
  ///
  /// In en, this message translates to:
  /// **'Open repairs'**
  String get dashboardOpenRepairs;

  /// No description provided for @dashboardLeasesEnding.
  ///
  /// In en, this message translates to:
  /// **'Leases ending in 60 days'**
  String get dashboardLeasesEnding;

  /// No description provided for @smsReminders.
  ///
  /// In en, this message translates to:
  /// **'SMS rent reminders'**
  String get smsReminders;

  /// No description provided for @smsRemindersHelp.
  ///
  /// In en, this message translates to:
  /// **'Text tenants 3 days before and on the due date.'**
  String get smsRemindersHelp;

  /// No description provided for @navRepairs.
  ///
  /// In en, this message translates to:
  /// **'Repairs'**
  String get navRepairs;

  /// No description provided for @repairsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No repairs here.'**
  String get repairsEmpty;

  /// No description provided for @repairActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get repairActive;

  /// No description provided for @repairOpen.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get repairOpen;

  /// No description provided for @repairInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get repairInProgress;

  /// No description provided for @repairDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get repairDone;

  /// No description provided for @addRepair.
  ///
  /// In en, this message translates to:
  /// **'Record repair'**
  String get addRepair;

  /// No description provided for @repairTitle.
  ///
  /// In en, this message translates to:
  /// **'What needs fixing'**
  String get repairTitle;

  /// No description provided for @repairCategory.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get repairCategory;

  /// No description provided for @repairDescription.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get repairDescription;

  /// No description provided for @repairUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get repairUnit;

  /// No description provided for @repairFromTenant.
  ///
  /// In en, this message translates to:
  /// **'From tenant'**
  String get repairFromTenant;

  /// No description provided for @repairOpenedOn.
  ///
  /// In en, this message translates to:
  /// **'Reported {date}'**
  String repairOpenedOn(String date);

  /// No description provided for @repairClosedOn.
  ///
  /// In en, this message translates to:
  /// **'Done {date}'**
  String repairClosedOn(String date);

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addPhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get takePhoto;

  /// No description provided for @choosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get choosePhoto;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @startRepair.
  ///
  /// In en, this message translates to:
  /// **'Start work'**
  String get startRepair;

  /// No description provided for @finishRepair.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get finishRepair;

  /// No description provided for @reopenRepair.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get reopenRepair;

  /// No description provided for @repairNote.
  ///
  /// In en, this message translates to:
  /// **'Note for the tenant (optional)'**
  String get repairNote;

  /// No description provided for @repairNoteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Plumber coming at 3pm'**
  String get repairNoteHint;

  /// No description provided for @notifyTenantSms.
  ///
  /// In en, this message translates to:
  /// **'Text the tenant'**
  String get notifyTenantSms;

  /// No description provided for @categoryWater.
  ///
  /// In en, this message translates to:
  /// **'Water supply'**
  String get categoryWater;

  /// No description provided for @categoryElectric.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get categoryElectric;

  /// No description provided for @categoryPlumbing.
  ///
  /// In en, this message translates to:
  /// **'Plumbing / leak'**
  String get categoryPlumbing;

  /// No description provided for @categoryDoorLock.
  ///
  /// In en, this message translates to:
  /// **'Door or lock'**
  String get categoryDoorLock;

  /// No description provided for @categoryRoof.
  ///
  /// In en, this message translates to:
  /// **'Roof or ceiling'**
  String get categoryRoof;

  /// No description provided for @categoryAppliance.
  ///
  /// In en, this message translates to:
  /// **'Appliance'**
  String get categoryAppliance;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @repairLink.
  ///
  /// In en, this message translates to:
  /// **'Tenant repair link'**
  String get repairLink;

  /// No description provided for @repairLinkHelp.
  ///
  /// In en, this message translates to:
  /// **'The tenant can report repairs with a photo here, without an app.'**
  String get repairLinkHelp;

  /// No description provided for @sendRepairLink.
  ///
  /// In en, this message translates to:
  /// **'Send by SMS'**
  String get sendRepairLink;

  /// No description provided for @shareRepairLink.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareRepairLink;

  /// No description provided for @resetRepairLink.
  ///
  /// In en, this message translates to:
  /// **'New link'**
  String get resetRepairLink;

  /// No description provided for @resetRepairLinkConfirm.
  ///
  /// In en, this message translates to:
  /// **'Make a new link? The old link will stop working.'**
  String get resetRepairLinkConfirm;

  /// No description provided for @repairLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Repair link sent to the tenant.'**
  String get repairLinkSent;

  /// No description provided for @reportPayments.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No payments} =1{1 payment} other{{count} payments}}'**
  String reportPayments(int count);

  /// No description provided for @reportByMonth.
  ///
  /// In en, this message translates to:
  /// **'By month'**
  String get reportByMonth;

  /// No description provided for @reportByProperty.
  ///
  /// In en, this message translates to:
  /// **'By property'**
  String get reportByProperty;

  /// No description provided for @reportByMethod.
  ///
  /// In en, this message translates to:
  /// **'By payment method'**
  String get reportByMethod;

  /// No description provided for @reportNone.
  ///
  /// In en, this message translates to:
  /// **'No rent received in this quarter.'**
  String get reportNone;

  /// No description provided for @reportSharePdf.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get reportSharePdf;

  /// No description provided for @reportDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Rent received as recorded in the app. This is not a tax calculation; confirm what you owe with an accountant or the tax office.'**
  String get reportDisclaimer;

  /// No description provided for @previousQuarter.
  ///
  /// In en, this message translates to:
  /// **'Previous quarter'**
  String get previousQuarter;

  /// No description provided for @nextQuarter.
  ///
  /// In en, this message translates to:
  /// **'Next quarter'**
  String get nextQuarter;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'No connection. Showing saved data.'**
  String get offlineBanner;

  /// No description provided for @pendingPaymentsBanner.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry not synced} other{{count} entries not synced}}'**
  String pendingPaymentsBanner(int count);

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @notSynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced'**
  String get notSynced;

  /// No description provided for @savedOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone'**
  String get savedOffline;

  /// No description provided for @savedOfflineHelp.
  ///
  /// In en, this message translates to:
  /// **'There is no connection. The payment will be sent automatically when you are back online. The SMS receipt goes out then.'**
  String get savedOfflineHelp;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not sync: {error}'**
  String syncFailed(String error);

  /// No description provided for @discardPending.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardPending;

  /// No description provided for @discardPendingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard this payment that was never sent?'**
  String get discardPendingConfirm;

  /// No description provided for @tenantExport.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get tenantExport;

  /// No description provided for @tenantAnonymize.
  ///
  /// In en, this message translates to:
  /// **'Remove personal data'**
  String get tenantAnonymize;

  /// No description provided for @tenantAnonymizeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}\'s name, phone, ID number, address and repair photos? Payment amounts stay in your records. This cannot be undone.'**
  String tenantAnonymizeConfirm(String name);

  /// No description provided for @tenantAnonymized.
  ///
  /// In en, this message translates to:
  /// **'Personal data removed.'**
  String get tenantAnonymized;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get sendFeedback;

  /// No description provided for @sendFeedbackHelp.
  ///
  /// In en, this message translates to:
  /// **'Tell us what broke or what is missing'**
  String get sendFeedbackHelp;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// No description provided for @telegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get telegram;

  /// No description provided for @telegramConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected: repair alerts come to Telegram'**
  String get telegramConnected;

  /// No description provided for @telegramNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Get an alert when a tenant reports a repair'**
  String get telegramNotConnected;

  /// No description provided for @telegramConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect Telegram'**
  String get telegramConnect;

  /// No description provided for @telegramDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Telegram'**
  String get telegramDisconnect;

  /// No description provided for @telegramDisconnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Stop repair alerts on Telegram?'**
  String get telegramDisconnectConfirm;

  /// No description provided for @telegramOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Telegram opens. Tap Start to finish connecting.'**
  String get telegramOpenHint;

  /// No description provided for @tenantOnTelegram.
  ///
  /// In en, this message translates to:
  /// **'Gets messages on Telegram'**
  String get tenantOnTelegram;

  /// No description provided for @voiceNotes.
  ///
  /// In en, this message translates to:
  /// **'Voice notes'**
  String get voiceNotes;

  /// No description provided for @voiceNote.
  ///
  /// In en, this message translates to:
  /// **'Voice note {number}'**
  String voiceNote(int number);

  /// No description provided for @sendReceipt.
  ///
  /// In en, this message translates to:
  /// **'Send receipt to the tenant'**
  String get sendReceipt;

  /// No description provided for @sendReceiptHelp.
  ///
  /// In en, this message translates to:
  /// **'On Telegram if they connected, otherwise by SMS'**
  String get sendReceiptHelp;

  /// No description provided for @sharedMeters.
  ///
  /// In en, this message translates to:
  /// **'Shared meters'**
  String get sharedMeters;

  /// No description provided for @sharedMetersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shared meters. Add one to split a water or electricity bill across units.'**
  String get sharedMetersEmpty;

  /// No description provided for @addMeter.
  ///
  /// In en, this message translates to:
  /// **'Add meter'**
  String get addMeter;

  /// No description provided for @meterName.
  ///
  /// In en, this message translates to:
  /// **'Meter name'**
  String get meterName;

  /// No description provided for @meterNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Main electricity'**
  String get meterNameHint;

  /// No description provided for @kindElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get kindElectricity;

  /// No description provided for @kindWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get kindWater;

  /// No description provided for @splitMethod.
  ///
  /// In en, this message translates to:
  /// **'How to split the bill'**
  String get splitMethod;

  /// No description provided for @splitEqual.
  ///
  /// In en, this message translates to:
  /// **'Equal shares'**
  String get splitEqual;

  /// No description provided for @splitPercent.
  ///
  /// In en, this message translates to:
  /// **'Fixed percentages'**
  String get splitPercent;

  /// No description provided for @splitSubmeter.
  ///
  /// In en, this message translates to:
  /// **'Sub-meter readings'**
  String get splitSubmeter;

  /// No description provided for @meterUnits.
  ///
  /// In en, this message translates to:
  /// **'Units on this meter'**
  String get meterUnits;

  /// No description provided for @sharePercent.
  ///
  /// In en, this message translates to:
  /// **'Share %'**
  String get sharePercent;

  /// No description provided for @sharesTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}% (must be 100%)'**
  String sharesTotal(String total);

  /// No description provided for @selectUnits.
  ///
  /// In en, this message translates to:
  /// **'Select at least one unit.'**
  String get selectUnits;

  /// No description provided for @bills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get bills;

  /// No description provided for @billsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bills entered yet.'**
  String get billsEmpty;

  /// No description provided for @enterBill.
  ///
  /// In en, this message translates to:
  /// **'Enter bill'**
  String get enterBill;

  /// No description provided for @billMonth.
  ///
  /// In en, this message translates to:
  /// **'Bill for'**
  String get billMonth;

  /// No description provided for @billAmount.
  ///
  /// In en, this message translates to:
  /// **'Bill amount (Br)'**
  String get billAmount;

  /// No description provided for @billDueDate.
  ///
  /// In en, this message translates to:
  /// **'Tenants pay by'**
  String get billDueDate;

  /// No description provided for @readings.
  ///
  /// In en, this message translates to:
  /// **'Readings'**
  String get readings;

  /// No description provided for @previousReading.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousReading;

  /// No description provided for @currentReading.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get currentReading;

  /// No description provided for @billPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo of the bill'**
  String get billPhoto;

  /// No description provided for @notifyTenants.
  ///
  /// In en, this message translates to:
  /// **'Tell tenants their share'**
  String get notifyTenants;

  /// No description provided for @previewSplit.
  ///
  /// In en, this message translates to:
  /// **'Preview split'**
  String get previewSplit;

  /// No description provided for @splitResult.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get splitResult;

  /// No description provided for @landlordShare.
  ///
  /// In en, this message translates to:
  /// **'Your share (vacant units): {amount}'**
  String landlordShare(String amount);

  /// No description provided for @vacant.
  ///
  /// In en, this message translates to:
  /// **'vacant'**
  String get vacant;

  /// No description provided for @saveBill.
  ///
  /// In en, this message translates to:
  /// **'Save bill'**
  String get saveBill;

  /// No description provided for @billSaved.
  ///
  /// In en, this message translates to:
  /// **'Bill saved. Each tenant\'s share was added to their rent.'**
  String get billSaved;

  /// No description provided for @equipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipment;

  /// No description provided for @equipmentEmpty.
  ///
  /// In en, this message translates to:
  /// **'No equipment yet. Add the generator, water tank or pump to get service reminders.'**
  String get equipmentEmpty;

  /// No description provided for @addEquipment.
  ///
  /// In en, this message translates to:
  /// **'Add equipment'**
  String get addEquipment;

  /// No description provided for @equipmentKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get equipmentKind;

  /// No description provided for @kindGenerator.
  ///
  /// In en, this message translates to:
  /// **'Generator'**
  String get kindGenerator;

  /// No description provided for @kindWaterTank.
  ///
  /// In en, this message translates to:
  /// **'Water tank'**
  String get kindWaterTank;

  /// No description provided for @kindPump.
  ///
  /// In en, this message translates to:
  /// **'Pump'**
  String get kindPump;

  /// No description provided for @kindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get kindOther;

  /// No description provided for @equipmentName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get equipmentName;

  /// No description provided for @serviceEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Service every (days)'**
  String get serviceEveryDays;

  /// No description provided for @lastServiced.
  ///
  /// In en, this message translates to:
  /// **'Last serviced'**
  String get lastServiced;

  /// No description provided for @neverServiced.
  ///
  /// In en, this message translates to:
  /// **'Not serviced yet'**
  String get neverServiced;

  /// No description provided for @nextService.
  ///
  /// In en, this message translates to:
  /// **'Next service {date}'**
  String nextService(String date);

  /// No description provided for @serviceOverdue.
  ///
  /// In en, this message translates to:
  /// **'Service overdue'**
  String get serviceOverdue;

  /// No description provided for @serviceDueIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Service due today} =1{Service due tomorrow} other{Service due in {days} days}}'**
  String serviceDueIn(int days);

  /// No description provided for @logService.
  ///
  /// In en, this message translates to:
  /// **'Log service'**
  String get logService;

  /// No description provided for @servicedOn.
  ///
  /// In en, this message translates to:
  /// **'Serviced on'**
  String get servicedOn;

  /// No description provided for @serviceCost.
  ///
  /// In en, this message translates to:
  /// **'Cost (Br, optional)'**
  String get serviceCost;

  /// No description provided for @serviceNotes.
  ///
  /// In en, this message translates to:
  /// **'What was done (optional)'**
  String get serviceNotes;

  /// No description provided for @dashboardServicesDue.
  ///
  /// In en, this message translates to:
  /// **'Services due'**
  String get dashboardServicesDue;

  /// No description provided for @announce.
  ///
  /// In en, this message translates to:
  /// **'Send announcement'**
  String get announce;

  /// No description provided for @announcement.
  ///
  /// In en, this message translates to:
  /// **'Message to all tenants'**
  String get announcement;

  /// No description provided for @announcementHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. No water tomorrow from 8 to 12.'**
  String get announcementHint;

  /// No description provided for @announcementPreview.
  ///
  /// In en, this message translates to:
  /// **'Check before sending'**
  String get announcementPreview;

  /// No description provided for @announcementRecipients.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tenant} other{{count} tenants}}'**
  String announcementRecipients(int count);

  /// No description provided for @announcementChannels.
  ///
  /// In en, this message translates to:
  /// **'{telegram} on Telegram (free) · {sms} by SMS'**
  String announcementChannels(int telegram, int sms);

  /// No description provided for @announcementSms.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No SMS} =1{1 SMS} other{{count} SMS}}'**
  String announcementSms(int count);

  /// No description provided for @announcementCost.
  ///
  /// In en, this message translates to:
  /// **'About {amount}'**
  String announcementCost(String amount);

  /// No description provided for @announcementSend.
  ///
  /// In en, this message translates to:
  /// **'Send to all'**
  String get announcementSend;

  /// No description provided for @announcementSent.
  ///
  /// In en, this message translates to:
  /// **'Announcement sent.'**
  String get announcementSent;

  /// No description provided for @utilityElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get utilityElectricity;

  /// No description provided for @utilityWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get utilityWater;

  /// No description provided for @listings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get listings;

  /// No description provided for @listingsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No listings yet. Open a vacant unit and choose “List this unit”.'**
  String get listingsEmpty;

  /// No description provided for @listUnit.
  ///
  /// In en, this message translates to:
  /// **'List this unit'**
  String get listUnit;

  /// No description provided for @viewListing.
  ///
  /// In en, this message translates to:
  /// **'View listing'**
  String get viewListing;

  /// No description provided for @askingRent.
  ///
  /// In en, this message translates to:
  /// **'Asking rent (Br)'**
  String get askingRent;

  /// No description provided for @availableFrom.
  ///
  /// In en, this message translates to:
  /// **'Available from'**
  String get availableFrom;

  /// No description provided for @listingDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get listingDescription;

  /// No description provided for @listingDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sunny, water tank, near the main road'**
  String get listingDescriptionHint;

  /// No description provided for @createListing.
  ///
  /// In en, this message translates to:
  /// **'Create listing'**
  String get createListing;

  /// No description provided for @listingDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get listingDraft;

  /// No description provided for @listingLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get listingLive;

  /// No description provided for @listingClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get listingClosed;

  /// No description provided for @listingSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get listingSuspended;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish for 30 days'**
  String get publish;

  /// No description provided for @closeListing.
  ///
  /// In en, this message translates to:
  /// **'Close listing'**
  String get closeListing;

  /// No description provided for @shareListing.
  ///
  /// In en, this message translates to:
  /// **'Share listing'**
  String get shareListing;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied.'**
  String get linkCopied;

  /// No description provided for @expiresOn.
  ///
  /// In en, this message translates to:
  /// **'Open until {date}'**
  String expiresOn(String date);

  /// No description provided for @rentAboveCap.
  ///
  /// In en, this message translates to:
  /// **'Above the allowed rent: the last rent was {last}, and the most allowed after the {cap}% cap is {max}. Under the rent law a new tenant\'s rent should match the renewal rent.'**
  String rentAboveCap(String last, String cap, String max);

  /// No description provided for @rentWithinCap.
  ///
  /// In en, this message translates to:
  /// **'Last rent {last}; up to {max} is within the yearly cap.'**
  String rentWithinCap(String last, String max);

  /// No description provided for @applications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applications;

  /// No description provided for @applicationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No applications yet. Share the listing to get some.'**
  String get applicationsEmpty;

  /// No description provided for @appNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get appNew;

  /// No description provided for @appShortlisted.
  ///
  /// In en, this message translates to:
  /// **'Shortlisted'**
  String get appShortlisted;

  /// No description provided for @appRejected.
  ///
  /// In en, this message translates to:
  /// **'Not chosen'**
  String get appRejected;

  /// No description provided for @appApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get appApproved;

  /// No description provided for @householdSize.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String householdSize(int count);

  /// No description provided for @moveInOn.
  ///
  /// In en, this message translates to:
  /// **'Move in {date}'**
  String moveInOn(String date);

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @shortlist.
  ///
  /// In en, this message translates to:
  /// **'Shortlist'**
  String get shortlist;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @approveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Approve {name}? This creates the tenant and a draft lease, closes the listing, and texts the other applicants that someone else was chosen.'**
  String approveConfirm(String name);

  /// No description provided for @leaseDraftBanner.
  ///
  /// In en, this message translates to:
  /// **'Draft lease from an approved application. Add the property condition and activate it to start rent.'**
  String get leaseDraftBanner;

  /// No description provided for @activateLease.
  ///
  /// In en, this message translates to:
  /// **'Activate lease'**
  String get activateLease;

  /// No description provided for @listingReports.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Reported once} other{Reported {count} times}}'**
  String listingReports(int count);

  /// No description provided for @addListingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get addListingPhoto;

  /// No description provided for @onlineRent.
  ///
  /// In en, this message translates to:
  /// **'Online rent (Chapa)'**
  String get onlineRent;

  /// No description provided for @onlineRentHelp.
  ///
  /// In en, this message translates to:
  /// **'Tenants pay with Telebirr, CBE Birr or bank; money goes to your bank account.'**
  String get onlineRentHelp;

  /// No description provided for @onlineRentOn.
  ///
  /// In en, this message translates to:
  /// **'On: tenants can pay online'**
  String get onlineRentOn;

  /// No description provided for @onlineRentOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get onlineRentOff;

  /// No description provided for @payoutAccount.
  ///
  /// In en, this message translates to:
  /// **'Payout bank account'**
  String get payoutAccount;

  /// No description provided for @bank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Account holder name'**
  String get accountName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get accountNumber;

  /// No description provided for @saveAccount.
  ///
  /// In en, this message translates to:
  /// **'Save bank account'**
  String get saveAccount;

  /// No description provided for @accountActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get accountActive;

  /// No description provided for @accountPending.
  ///
  /// In en, this message translates to:
  /// **'Setting up…'**
  String get accountPending;

  /// No description provided for @accountFailed.
  ///
  /// In en, this message translates to:
  /// **'Chapa could not set up this account. Check the details.'**
  String get accountFailed;

  /// No description provided for @acceptOnlineRent.
  ///
  /// In en, this message translates to:
  /// **'Accept online rent'**
  String get acceptOnlineRent;

  /// No description provided for @onlineRentFee.
  ///
  /// In en, this message translates to:
  /// **'Each online payment: our fee of {fee} and Chapa\'s fee (about 1.5%) are taken before the rest reaches your bank.'**
  String onlineRentFee(String fee);

  /// No description provided for @payLink.
  ///
  /// In en, this message translates to:
  /// **'Tenant pay link'**
  String get payLink;

  /// No description provided for @payLinkHelp.
  ///
  /// In en, this message translates to:
  /// **'The tenant can pay rent online here. It is also added to rent reminders.'**
  String get payLinkHelp;

  /// No description provided for @sendPayLink.
  ///
  /// In en, this message translates to:
  /// **'Send by SMS'**
  String get sendPayLink;

  /// No description provided for @payLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Pay link sent to the tenant.'**
  String get payLinkSent;

  /// No description provided for @paidOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get paidOnline;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// No description provided for @addExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get addExpense;

  /// No description provided for @allProperties.
  ///
  /// In en, this message translates to:
  /// **'All properties'**
  String get allProperties;

  /// No description provided for @expensesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet. Record what you spend on repairs, land lease, utilities and more; repair and service costs are added for you.'**
  String get expensesEmpty;

  /// No description provided for @expensesTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get expensesTotal;

  /// No description provided for @expenseAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get expenseAutomatic;

  /// No description provided for @expenseAutomaticHelp.
  ///
  /// In en, this message translates to:
  /// **'Added automatically from a repair, an equipment service or a shared meter bill. Change it there.'**
  String get expenseAutomaticHelp;

  /// No description provided for @expenseVendor.
  ///
  /// In en, this message translates to:
  /// **'Paid to'**
  String get expenseVendor;

  /// No description provided for @expenseVendorOptional.
  ///
  /// In en, this message translates to:
  /// **'Paid to (optional)'**
  String get expenseVendorOptional;

  /// No description provided for @addReceiptPhoto.
  ///
  /// In en, this message translates to:
  /// **'Receipt photo'**
  String get addReceiptPhoto;

  /// No description provided for @deleteExpenseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this expense?'**
  String get deleteExpenseConfirm;

  /// No description provided for @expenseProperty.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get expenseProperty;

  /// No description provided for @expenseUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get expenseUnit;

  /// No description provided for @expenseWholeProperty.
  ///
  /// In en, this message translates to:
  /// **'Whole property'**
  String get expenseWholeProperty;

  /// No description provided for @expenseCategory.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expenseCategory;

  /// No description provided for @expenseAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (Br)'**
  String get expenseAmount;

  /// No description provided for @expenseDate.
  ///
  /// In en, this message translates to:
  /// **'Date paid'**
  String get expenseDate;

  /// No description provided for @expenseDescription.
  ///
  /// In en, this message translates to:
  /// **'What for'**
  String get expenseDescription;

  /// No description provided for @expenseDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. New water pump'**
  String get expenseDescriptionHint;

  /// No description provided for @expenseRepair.
  ///
  /// In en, this message translates to:
  /// **'Repairs'**
  String get expenseRepair;

  /// No description provided for @expenseMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Equipment service'**
  String get expenseMaintenance;

  /// No description provided for @expenseLandLease.
  ///
  /// In en, this message translates to:
  /// **'Land lease'**
  String get expenseLandLease;

  /// No description provided for @expenseUtility.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get expenseUtility;

  /// No description provided for @expenseTax.
  ///
  /// In en, this message translates to:
  /// **'Taxes and fees'**
  String get expenseTax;

  /// No description provided for @expenseInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get expenseInsurance;

  /// No description provided for @expenseSecurityCleaning.
  ///
  /// In en, this message translates to:
  /// **'Guard and cleaning'**
  String get expenseSecurityCleaning;

  /// No description provided for @expenseOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get expenseOther;

  /// No description provided for @dashboardExpenses.
  ///
  /// In en, this message translates to:
  /// **'Spent this month'**
  String get dashboardExpenses;

  /// No description provided for @repairCost.
  ///
  /// In en, this message translates to:
  /// **'Cost (Br, optional)'**
  String get repairCost;

  /// No description provided for @repairCostHelp.
  ///
  /// In en, this message translates to:
  /// **'Recorded as an expense'**
  String get repairCostHelp;

  /// No description provided for @repairCostRecorded.
  ///
  /// In en, this message translates to:
  /// **'Repair cost, recorded as an expense'**
  String get repairCostRecorded;

  /// No description provided for @reportExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get reportExpenses;

  /// No description provided for @reportNoExpenses.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded'**
  String get reportNoExpenses;

  /// No description provided for @reportTotalReceived.
  ///
  /// In en, this message translates to:
  /// **'Rent received'**
  String get reportTotalReceived;

  /// No description provided for @reportExpensesTotal.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get reportExpensesTotal;

  /// No description provided for @reportNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get reportNet;

  /// No description provided for @reportExpensesNote.
  ///
  /// In en, this message translates to:
  /// **'Expenses are what you recorded in the app. Ask your accountant which ones are deductible.'**
  String get reportExpensesNote;

  /// No description provided for @moveOut.
  ///
  /// In en, this message translates to:
  /// **'Move out'**
  String get moveOut;

  /// No description provided for @moveOutInProgress.
  ///
  /// In en, this message translates to:
  /// **'Move-out in progress'**
  String get moveOutInProgress;

  /// No description provided for @settleMoveOut.
  ///
  /// In en, this message translates to:
  /// **'Settle deposit and end lease'**
  String get settleMoveOut;

  /// No description provided for @settleMoveOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get settleMoveOutConfirm;

  /// No description provided for @settleRefundLine.
  ///
  /// In en, this message translates to:
  /// **'Refund to the tenant: {amount}'**
  String settleRefundLine(String amount);

  /// No description provided for @settleNoRefund.
  ///
  /// In en, this message translates to:
  /// **'Nothing to refund: the deposit is used up by the deductions.'**
  String get settleNoRefund;

  /// No description provided for @moveOutBalanceOwed.
  ///
  /// In en, this message translates to:
  /// **'The tenant will still owe {amount}.'**
  String moveOutBalanceOwed(String amount);

  /// No description provided for @settleEndsLease.
  ///
  /// In en, this message translates to:
  /// **'This ends the lease, marks the unit vacant and can\'t be undone.'**
  String get settleEndsLease;

  /// No description provided for @refundReference.
  ///
  /// In en, this message translates to:
  /// **'Refund reference (optional)'**
  String get refundReference;

  /// No description provided for @sendStatementToTenant.
  ///
  /// In en, this message translates to:
  /// **'Send the statement to the tenant'**
  String get sendStatementToTenant;

  /// No description provided for @moveOutCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition check'**
  String get moveOutCondition;

  /// No description provided for @movedOutOn.
  ///
  /// In en, this message translates to:
  /// **'Move-out date'**
  String get movedOutOn;

  /// No description provided for @keysReturned.
  ///
  /// In en, this message translates to:
  /// **'Keys returned'**
  String get keysReturned;

  /// No description provided for @conditionNotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add notes on the condition (walls, floors, meters…)'**
  String get conditionNotesEmpty;

  /// No description provided for @deductions.
  ///
  /// In en, this message translates to:
  /// **'Deductions'**
  String get deductions;

  /// No description provided for @addDeduction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addDeduction;

  /// No description provided for @noDeductions.
  ///
  /// In en, this message translates to:
  /// **'No deductions. The whole deposit is refunded.'**
  String get noDeductions;

  /// No description provided for @deductionKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get deductionKind;

  /// No description provided for @deductionDescription.
  ///
  /// In en, this message translates to:
  /// **'What for'**
  String get deductionDescription;

  /// No description provided for @deductionDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Repaint bedroom wall'**
  String get deductionDescriptionHint;

  /// No description provided for @deductionUnpaidRent.
  ///
  /// In en, this message translates to:
  /// **'Unpaid rent'**
  String get deductionUnpaidRent;

  /// No description provided for @deductionUnpaidUtility.
  ///
  /// In en, this message translates to:
  /// **'Unpaid utility share'**
  String get deductionUnpaidUtility;

  /// No description provided for @deductionDamage.
  ///
  /// In en, this message translates to:
  /// **'Damage'**
  String get deductionDamage;

  /// No description provided for @deductionCleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get deductionCleaning;

  /// No description provided for @deductionKeys.
  ///
  /// In en, this message translates to:
  /// **'Keys'**
  String get deductionKeys;

  /// No description provided for @deductionOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get deductionOther;

  /// No description provided for @depositHeld.
  ///
  /// In en, this message translates to:
  /// **'Deposit held'**
  String get depositHeld;

  /// No description provided for @refund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get refund;

  /// No description provided for @stillOwed.
  ///
  /// In en, this message translates to:
  /// **'Still owed'**
  String get stillOwed;

  /// No description provided for @moveOutSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled. The lease has ended.'**
  String get moveOutSettled;

  /// No description provided for @refundedBy.
  ///
  /// In en, this message translates to:
  /// **'Refunded by {method}'**
  String refundedBy(String method);

  /// No description provided for @depositStatement.
  ///
  /// In en, this message translates to:
  /// **'Deposit statement'**
  String get depositStatement;

  /// No description provided for @shareStatement.
  ///
  /// In en, this message translates to:
  /// **'Share statement (PDF)'**
  String get shareStatement;

  /// No description provided for @statementSent.
  ///
  /// In en, this message translates to:
  /// **'Statement sent to the tenant.'**
  String get statementSent;

  /// No description provided for @methodDeposit.
  ///
  /// In en, this message translates to:
  /// **'From deposit'**
  String get methodDeposit;

  /// No description provided for @tenantPage.
  ///
  /// In en, this message translates to:
  /// **'Tenant page'**
  String get tenantPage;

  /// No description provided for @tenantPageHelp.
  ///
  /// In en, this message translates to:
  /// **'The tenant\'s own page: balance, receipts, repairs and announcements. No app needed.'**
  String get tenantPageHelp;

  /// No description provided for @tenantPageSent.
  ///
  /// In en, this message translates to:
  /// **'Link sent to the tenant.'**
  String get tenantPageSent;

  /// No description provided for @sendToTenant.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendToTenant;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @resetLink.
  ///
  /// In en, this message translates to:
  /// **'New link'**
  String get resetLink;

  /// No description provided for @resetTenantPageConfirm.
  ///
  /// In en, this message translates to:
  /// **'Make a new link? The old one will stop working.'**
  String get resetTenantPageConfirm;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @teamHelp.
  ///
  /// In en, this message translates to:
  /// **'A second owner, and caretakers who record payments and handle repairs'**
  String get teamHelp;

  /// No description provided for @secondOwner.
  ///
  /// In en, this message translates to:
  /// **'Second owner'**
  String get secondOwner;

  /// No description provided for @caretakers.
  ///
  /// In en, this message translates to:
  /// **'Caretakers'**
  String get caretakers;

  /// No description provided for @addSecondOwner.
  ///
  /// In en, this message translates to:
  /// **'Add second owner'**
  String get addSecondOwner;

  /// No description provided for @secondOwnerCan.
  ///
  /// In en, this message translates to:
  /// **'A husband, wife or business partner can manage the same homes from their own phone. They can do everything you can, except close the account, change the bank account for online rent, or add or remove an owner.'**
  String get secondOwnerCan;

  /// No description provided for @secondOwnerInviteHelp.
  ///
  /// In en, this message translates to:
  /// **'They will see all your homes, tenants, payments and reports. Leases and receipts stay in the main owner\'s name.'**
  String get secondOwnerInviteHelp;

  /// No description provided for @secondOwnerWith.
  ///
  /// In en, this message translates to:
  /// **'Second owner with {name}'**
  String secondOwnerWith(String name);

  /// No description provided for @secondOwnerHelp.
  ///
  /// In en, this message translates to:
  /// **'Leases and receipts are in the main owner\'s name.'**
  String get secondOwnerHelp;

  /// No description provided for @addCaretaker.
  ///
  /// In en, this message translates to:
  /// **'Add caretaker'**
  String get addCaretaker;

  /// No description provided for @sendInvite.
  ///
  /// In en, this message translates to:
  /// **'Send invite'**
  String get sendInvite;

  /// No description provided for @caretakerName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get caretakerName;

  /// No description provided for @inviteHelp.
  ///
  /// In en, this message translates to:
  /// **'They get an SMS telling them to install the app and log in with this number.'**
  String get inviteHelp;

  /// No description provided for @caretakerCan.
  ///
  /// In en, this message translates to:
  /// **'Caretakers can record payments, handle repairs, enter meter bills and send announcements. They can\'t see reports, expenses or saved ID numbers, change money settings, or create, end or delete leases and properties.'**
  String get caretakerCan;

  /// No description provided for @teamEmpty.
  ///
  /// In en, this message translates to:
  /// **'No caretakers yet.'**
  String get teamEmpty;

  /// No description provided for @caretakerJoined.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get caretakerJoined;

  /// No description provided for @caretakerInvited.
  ///
  /// In en, this message translates to:
  /// **'Invited, not logged in yet'**
  String get caretakerInvited;

  /// No description provided for @removeCaretaker.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeCaretaker;

  /// No description provided for @removeCaretakerConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}? They will be signed out and can\'t log in again unless you add them back.'**
  String removeCaretakerConfirm(String name);

  /// No description provided for @workingFor.
  ///
  /// In en, this message translates to:
  /// **'Caretaker for {name}'**
  String workingFor(String name);

  /// No description provided for @caretakerHelp.
  ///
  /// In en, this message translates to:
  /// **'Some actions are only for the landlord.'**
  String get caretakerHelp;

  /// No description provided for @loggedBy.
  ///
  /// In en, this message translates to:
  /// **'Logged by {name}'**
  String loggedBy(String name);

  /// No description provided for @handledBy.
  ///
  /// In en, this message translates to:
  /// **'Handled by {name}'**
  String handledBy(String name);

  /// No description provided for @onlyLandlordSettles.
  ///
  /// In en, this message translates to:
  /// **'Only the landlord can settle the deposit and end the lease.'**
  String get onlyLandlordSettles;

  /// No description provided for @renewLease.
  ///
  /// In en, this message translates to:
  /// **'Renew lease'**
  String get renewLease;

  /// No description provided for @renewLeaseHelp.
  ///
  /// In en, this message translates to:
  /// **'Ends in {days} days. Extend it to a new end date.'**
  String renewLeaseHelp(int days);

  /// No description provided for @renew.
  ///
  /// In en, this message translates to:
  /// **'Renew'**
  String get renew;

  /// No description provided for @currentEnd.
  ///
  /// In en, this message translates to:
  /// **'Current end: {date}'**
  String currentEnd(String date);

  /// No description provided for @newEndDate.
  ///
  /// In en, this message translates to:
  /// **'New end date'**
  String get newEndDate;

  /// No description provided for @rentFrom.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent from {date} (Br)'**
  String rentFrom(String date);

  /// No description provided for @maxRentHint.
  ///
  /// In en, this message translates to:
  /// **'Up to {amount} ({cap}% yearly limit)'**
  String maxRentHint(String amount, String cap);

  /// No description provided for @leaseRenewed.
  ///
  /// In en, this message translates to:
  /// **'Lease renewed'**
  String get leaseRenewed;

  /// No description provided for @leaseRenewedBody.
  ///
  /// In en, this message translates to:
  /// **'Now ends {date}. Rent: {rent}. Print the addendum, sign it with the tenant and register it with the woreda.'**
  String leaseRenewedBody(String date, String rent);

  /// No description provided for @renewalAddendum.
  ///
  /// In en, this message translates to:
  /// **'Renewal addendum'**
  String get renewalAddendum;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @leasesEnding.
  ///
  /// In en, this message translates to:
  /// **'Leases ending soon'**
  String get leasesEnding;

  /// No description provided for @leasesEndingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No leases end in the next 60 days.'**
  String get leasesEndingEmpty;

  /// No description provided for @aboveYearlyLimit.
  ///
  /// In en, this message translates to:
  /// **'Above the yearly limit.'**
  String get aboveYearlyLimit;

  /// No description provided for @increaseTooSoon.
  ///
  /// In en, this message translates to:
  /// **'Rent can only go up once in 12 months. The next increase can start on {date}.'**
  String increaseTooSoon(String date);

  /// No description provided for @reportShareExcel.
  ///
  /// In en, this message translates to:
  /// **'Share Excel for accountant'**
  String get reportShareExcel;

  /// No description provided for @reportShareExcelHelp.
  ///
  /// In en, this message translates to:
  /// **'Every payment and expense, a rent roll and a summary, in a spreadsheet.'**
  String get reportShareExcelHelp;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get pushNotifications;

  /// No description provided for @pushNotificationsHelp.
  ///
  /// In en, this message translates to:
  /// **'New repairs, payments and lease reminders on this phone'**
  String get pushNotificationsHelp;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @arrears.
  ///
  /// In en, this message translates to:
  /// **'Late rent'**
  String get arrears;

  /// No description provided for @arrearsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nobody is behind on rent.'**
  String get arrearsEmpty;

  /// No description provided for @daysOverdue.
  ///
  /// In en, this message translates to:
  /// **'{days} days overdue'**
  String daysOverdue(int days);

  /// No description provided for @monthsBehind.
  ///
  /// In en, this message translates to:
  /// **'{count} months behind'**
  String monthsBehind(int count);

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step: {step}'**
  String nextStep(String step);

  /// No description provided for @onPaymentPlan.
  ///
  /// In en, this message translates to:
  /// **'On a payment plan'**
  String get onPaymentPlan;

  /// No description provided for @arrearsCleared.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get arrearsCleared;

  /// No description provided for @arrearsReminder.
  ///
  /// In en, this message translates to:
  /// **'Friendly reminder'**
  String get arrearsReminder;

  /// No description provided for @arrearsNotice.
  ///
  /// In en, this message translates to:
  /// **'Firm notice'**
  String get arrearsNotice;

  /// No description provided for @arrearsDemandLetter.
  ///
  /// In en, this message translates to:
  /// **'Demand letter'**
  String get arrearsDemandLetter;

  /// No description provided for @arrearsPlan.
  ///
  /// In en, this message translates to:
  /// **'Payment plan'**
  String get arrearsPlan;

  /// No description provided for @arrearsNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get arrearsNote;

  /// No description provided for @arrearsReminderHelp.
  ///
  /// In en, this message translates to:
  /// **'A polite SMS with the amount and their tenant page, asking them to pay or call to agree a date.'**
  String get arrearsReminderHelp;

  /// No description provided for @arrearsNoticeHelp.
  ///
  /// In en, this message translates to:
  /// **'An SMS asking them to pay within 7 days or agree a payment plan.'**
  String get arrearsNoticeHelp;

  /// No description provided for @arrearsDemandLetterHelp.
  ///
  /// In en, this message translates to:
  /// **'A formal letter (PDF) listing each unpaid month with a 15-day deadline, to print and deliver.'**
  String get arrearsDemandLetterHelp;

  /// No description provided for @arrearsSent.
  ///
  /// In en, this message translates to:
  /// **'Sent to the tenant.'**
  String get arrearsSent;

  /// No description provided for @arrearsHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get arrearsHistory;

  /// No description provided for @arrearsNoHistory.
  ///
  /// In en, this message translates to:
  /// **'Nothing done yet.'**
  String get arrearsNoHistory;

  /// No description provided for @arrearsNoteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Called, will pay on Friday'**
  String get arrearsNoteHint;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @agreePlan.
  ///
  /// In en, this message translates to:
  /// **'Agree plan'**
  String get agreePlan;

  /// No description provided for @planIntro.
  ///
  /// In en, this message translates to:
  /// **'Split {amount} into monthly instalments. The tenant is reminded the day before each one.'**
  String planIntro(String amount);

  /// No description provided for @instalments.
  ///
  /// In en, this message translates to:
  /// **'Instalments'**
  String get instalments;

  /// No description provided for @firstInstalment.
  ///
  /// In en, this message translates to:
  /// **'First instalment'**
  String get firstInstalment;

  /// No description provided for @planProgress.
  ///
  /// In en, this message translates to:
  /// **'Plan: {paid} of {total} paid'**
  String planProgress(String paid, String total);

  /// No description provided for @cancelPlan.
  ///
  /// In en, this message translates to:
  /// **'Cancel plan'**
  String get cancelPlan;

  /// No description provided for @cancelPlanConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this payment plan?'**
  String get cancelPlanConfirm;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @leaseAgreement.
  ///
  /// In en, this message translates to:
  /// **'Lease agreement'**
  String get leaseAgreement;

  /// No description provided for @registrationNo.
  ///
  /// In en, this message translates to:
  /// **'No. {number}'**
  String registrationNo(String number);

  /// No description provided for @agreementBlanks.
  ///
  /// In en, this message translates to:
  /// **'Left blank to fill in by hand: {fields}'**
  String agreementBlanks(String fields);

  /// No description provided for @missingTenantIdNumber.
  ///
  /// In en, this message translates to:
  /// **'tenant ID number'**
  String get missingTenantIdNumber;

  /// No description provided for @missingPropertyLocation.
  ///
  /// In en, this message translates to:
  /// **'property location'**
  String get missingPropertyLocation;

  /// No description provided for @agreementPdf.
  ///
  /// In en, this message translates to:
  /// **'Agreement PDF'**
  String get agreementPdf;

  /// No description provided for @extraTerms.
  ///
  /// In en, this message translates to:
  /// **'Extra terms'**
  String get extraTerms;

  /// No description provided for @editRegistration.
  ///
  /// In en, this message translates to:
  /// **'Edit registration'**
  String get editRegistration;

  /// No description provided for @recordRegistration.
  ///
  /// In en, this message translates to:
  /// **'Record registration'**
  String get recordRegistration;

  /// No description provided for @signedCopy.
  ///
  /// In en, this message translates to:
  /// **'Signed copy'**
  String get signedCopy;

  /// No description provided for @agreementLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language of the agreement'**
  String get agreementLanguage;

  /// No description provided for @agreementLanguageHelp.
  ///
  /// In en, this message translates to:
  /// **'Both puts the English under each Amharic clause.'**
  String get agreementLanguageHelp;

  /// No description provided for @bothLanguages.
  ///
  /// In en, this message translates to:
  /// **'Amharic and English'**
  String get bothLanguages;

  /// No description provided for @extraTermsHelp.
  ///
  /// In en, this message translates to:
  /// **'Added to the agreement as its own clause, for example house rules.'**
  String get extraTermsHelp;

  /// No description provided for @extraTermsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. No pets. Quiet after 10 pm. Rubbish out on Tuesdays.'**
  String get extraTermsHint;

  /// No description provided for @registrationDate.
  ///
  /// In en, this message translates to:
  /// **'Date registered'**
  String get registrationDate;

  /// No description provided for @registrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration number (optional)'**
  String get registrationNumber;

  /// No description provided for @registrationOffice.
  ///
  /// In en, this message translates to:
  /// **'Office (optional)'**
  String get registrationOffice;

  /// No description provided for @registrationOfficeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bole Woreda 03'**
  String get registrationOfficeHint;

  /// No description provided for @clearRegistration.
  ///
  /// In en, this message translates to:
  /// **'Remove registration'**
  String get clearRegistration;

  /// No description provided for @leasesToRegister.
  ///
  /// In en, this message translates to:
  /// **'Leases to register'**
  String get leasesToRegister;

  /// No description provided for @leasesToRegisterEmpty.
  ///
  /// In en, this message translates to:
  /// **'All active leases are registered.'**
  String get leasesToRegisterEmpty;

  /// No description provided for @startedOn.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String startedOn(String date);

  /// No description provided for @unregisteredBanner.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lease isn\'t registered yet} other{{count} leases aren\'t registered yet}}'**
  String unregisteredBanner(int count);

  /// No description provided for @unregisteredBannerHelp.
  ///
  /// In en, this message translates to:
  /// **'Print the agreement, sign it and register it with the woreda.'**
  String get unregisteredBannerHelp;

  /// No description provided for @registeredDate.
  ///
  /// In en, this message translates to:
  /// **'Registered {date}'**
  String registeredDate(String date);

  /// No description provided for @pasteSms.
  ///
  /// In en, this message translates to:
  /// **'Paste payment SMS'**
  String get pasteSms;

  /// No description provided for @pasteSmsHelp.
  ///
  /// In en, this message translates to:
  /// **'Copy the Telebirr or bank confirmation message, then paste it here. The amount, reference and date are filled in for you to check.'**
  String get pasteSmsHelp;

  /// No description provided for @pasteSmsHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the SMS here'**
  String get pasteSmsHint;

  /// No description provided for @pasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get pasteFromClipboard;

  /// No description provided for @smsNoAmount.
  ///
  /// In en, this message translates to:
  /// **'No amount found in this message. Check that you copied the whole SMS.'**
  String get smsNoAmount;

  /// No description provided for @smsFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get smsFrom;

  /// No description provided for @useSms.
  ///
  /// In en, this message translates to:
  /// **'Use these details'**
  String get useSms;

  /// No description provided for @smsFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled in from the SMS. Check the details before saving.'**
  String get smsFilled;

  /// No description provided for @smsOtherPayer.
  ///
  /// In en, this message translates to:
  /// **'This message seems to be from {payer}, not {tenant}. Check before saving.'**
  String smsOtherPayer(String payer, String tenant);

  /// No description provided for @smsPickLease.
  ///
  /// In en, this message translates to:
  /// **'Which tenant is this payment from?'**
  String get smsPickLease;

  /// No description provided for @smsLikely.
  ///
  /// In en, this message translates to:
  /// **'Likely'**
  String get smsLikely;

  /// No description provided for @smsNoLeases.
  ///
  /// In en, this message translates to:
  /// **'No active leases.'**
  String get smsNoLeases;

  /// No description provided for @statement.
  ///
  /// In en, this message translates to:
  /// **'Statement of account'**
  String get statement;

  /// No description provided for @wholeLease.
  ///
  /// In en, this message translates to:
  /// **'Whole lease'**
  String get wholeLease;

  /// No description provided for @thisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get thisYear;

  /// No description provided for @last3Months.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get last3Months;

  /// No description provided for @customRange.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get customRange;

  /// No description provided for @openingBalance.
  ///
  /// In en, this message translates to:
  /// **'Brought forward'**
  String get openingBalance;

  /// No description provided for @totalCharged.
  ///
  /// In en, this message translates to:
  /// **'Charged'**
  String get totalCharged;

  /// No description provided for @totalPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get totalPaid;

  /// No description provided for @closingBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get closingBalance;

  /// No description provided for @balanceOwed.
  ///
  /// In en, this message translates to:
  /// **'{amount} owed'**
  String balanceOwed(String amount);

  /// No description provided for @balanceAhead.
  ///
  /// In en, this message translates to:
  /// **'{amount} paid ahead'**
  String balanceAhead(String amount);

  /// No description provided for @statementEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing charged or paid in this period.'**
  String get statementEmpty;

  /// No description provided for @shareStatementPdf.
  ///
  /// In en, this message translates to:
  /// **'Share statement (PDF)'**
  String get shareStatementPdf;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @getStartedHelp.
  ///
  /// In en, this message translates to:
  /// **'A few steps to start collecting rent with the app.'**
  String get getStartedHelp;

  /// No description provided for @stepsDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String stepsDone(int done, int total);

  /// No description provided for @setupComplete.
  ///
  /// In en, this message translates to:
  /// **'All set up. Well done!'**
  String get setupComplete;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get optional;

  /// No description provided for @setupProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get setupProfileTitle;

  /// No description provided for @setupProfileHelp.
  ///
  /// In en, this message translates to:
  /// **'It goes on receipts, agreements and messages to tenants.'**
  String get setupProfileHelp;

  /// No description provided for @yourFullName.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get yourFullName;

  /// No description provided for @yourFullNameHelp.
  ///
  /// In en, this message translates to:
  /// **'As tenants know you, e.g. Abel Kebede'**
  String get yourFullNameHelp;

  /// No description provided for @setupPropertyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your property'**
  String get setupPropertyTitle;

  /// No description provided for @setupPropertyHelp.
  ///
  /// In en, this message translates to:
  /// **'The compound or building, with its sub-city and woreda.'**
  String get setupPropertyHelp;

  /// No description provided for @setupUnitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add the rooms or apartments'**
  String get setupUnitsTitle;

  /// No description provided for @setupUnitsHelp.
  ///
  /// In en, this message translates to:
  /// **'Open the property and add each unit you rent out.'**
  String get setupUnitsHelp;

  /// No description provided for @setupTenantTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a tenant'**
  String get setupTenantTitle;

  /// No description provided for @setupTenantHelp.
  ///
  /// In en, this message translates to:
  /// **'Name and phone number; they get receipts by SMS or Telegram.'**
  String get setupTenantHelp;

  /// No description provided for @setupLeaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a lease'**
  String get setupLeaseTitle;

  /// No description provided for @setupLeaseHelp.
  ///
  /// In en, this message translates to:
  /// **'Open a property and tap a vacant unit to add the lease. Rent is then charged every month.'**
  String get setupLeaseHelp;

  /// No description provided for @setupPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Record a payment'**
  String get setupPaymentTitle;

  /// No description provided for @setupPaymentHelp.
  ///
  /// In en, this message translates to:
  /// **'From the Payments tab, or paste a Telebirr or bank SMS. The tenant gets a receipt.'**
  String get setupPaymentHelp;

  /// No description provided for @setupTenantPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Send a tenant their page'**
  String get setupTenantPageTitle;

  /// No description provided for @setupTenantPageHelp.
  ///
  /// In en, this message translates to:
  /// **'Open a lease and send the tenant page: balance, receipts and repairs, no app needed.'**
  String get setupTenantPageHelp;

  /// No description provided for @setupTelegramTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Telegram'**
  String get setupTelegramTitle;

  /// No description provided for @setupTelegramHelp.
  ///
  /// In en, this message translates to:
  /// **'Get repair and payment alerts on Telegram for free.'**
  String get setupTelegramHelp;

  /// No description provided for @setupCaretakerTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite a caretaker'**
  String get setupCaretakerTitle;

  /// No description provided for @setupCaretakerHelp.
  ///
  /// In en, this message translates to:
  /// **'Someone on site who logs payments and handles repairs.'**
  String get setupCaretakerHelp;

  /// No description provided for @documentDetails.
  ///
  /// In en, this message translates to:
  /// **'Details for documents'**
  String get documentDetails;

  /// No description provided for @documentDetailsHelp.
  ///
  /// In en, this message translates to:
  /// **'Your name, ID number and address, printed on lease agreements and letters.'**
  String get documentDetailsHelp;

  /// No description provided for @documentDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Add your ID number and address so agreements don\'t print blanks.'**
  String get documentDetailsMissing;

  /// No description provided for @idNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'ID number (kebele ID or Fayda)'**
  String get idNumberLabel;

  /// No description provided for @idNumberPrivate.
  ///
  /// In en, this message translates to:
  /// **'Kept encrypted; only printed on your documents.'**
  String get idNumberPrivate;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Your address'**
  String get addressLabel;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bole, Woreda 03, house 55'**
  String get addressHint;

  /// No description provided for @missingLandlordIdNumber.
  ///
  /// In en, this message translates to:
  /// **'your ID number (Settings)'**
  String get missingLandlordIdNumber;

  /// No description provided for @prepaidRent.
  ///
  /// In en, this message translates to:
  /// **'Rent paid ahead (after move-out)'**
  String get prepaidRent;

  /// No description provided for @reportRefunded.
  ///
  /// In en, this message translates to:
  /// **'Rent refunded'**
  String get reportRefunded;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @rentReminders.
  ///
  /// In en, this message translates to:
  /// **'Rent reminders'**
  String get rentReminders;

  /// No description provided for @rentRemindersHelp.
  ///
  /// In en, this message translates to:
  /// **'Reminders before and on the due day. Receipts and notices are always sent.'**
  String get rentRemindersHelp;

  /// No description provided for @quietHoursNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing is sent between 9 pm and 7 am; those messages go out at 7 am.'**
  String get quietHoursNote;

  /// No description provided for @noMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages sent yet.'**
  String get noMessages;

  /// No description provided for @messageSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get messageSent;

  /// No description provided for @messageFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get messageFailed;

  /// No description provided for @messageQueued.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get messageQueued;

  /// No description provided for @messageScheduled.
  ///
  /// In en, this message translates to:
  /// **'At {time}'**
  String messageScheduled(String time);

  /// No description provided for @remindersOff.
  ///
  /// In en, this message translates to:
  /// **'Reminders off'**
  String get remindersOff;

  /// No description provided for @annualSummary.
  ///
  /// In en, this message translates to:
  /// **'Annual summary'**
  String get annualSummary;

  /// No description provided for @averageOccupancy.
  ///
  /// In en, this message translates to:
  /// **'Average occupancy'**
  String get averageOccupancy;

  /// No description provided for @occupancyShort.
  ///
  /// In en, this message translates to:
  /// **'{percent}% let'**
  String occupancyShort(int percent);

  /// No description provided for @wholeYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get wholeYear;

  /// No description provided for @downloadMyData.
  ///
  /// In en, this message translates to:
  /// **'Download my data'**
  String get downloadMyData;

  /// No description provided for @downloadMyDataHelp.
  ///
  /// In en, this message translates to:
  /// **'Everything in the app as spreadsheet files (ZIP).'**
  String get downloadMyDataHelp;

  /// No description provided for @preparingData.
  ///
  /// In en, this message translates to:
  /// **'Preparing your data…'**
  String get preparingData;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountHelp.
  ///
  /// In en, this message translates to:
  /// **'Removes your account and all its data after 30 days.'**
  String get deleteAccountHelp;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'Your properties, tenants, leases, payments, photos, caretakers and second owner will be deleted 30 days from now. Until then you can change your mind. Download your data first if you want a copy.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete in 30 days'**
  String get deleteAccountConfirm;

  /// No description provided for @typeYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Type your phone number to confirm'**
  String get typeYourPhone;

  /// No description provided for @deletionScheduled.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted on {date}.'**
  String deletionScheduled(String date);

  /// No description provided for @keepAccount.
  ///
  /// In en, this message translates to:
  /// **'Keep account'**
  String get keepAccount;

  /// No description provided for @savedOfflineItemHelp.
  ///
  /// In en, this message translates to:
  /// **'There is no connection. It will be sent automatically when you are back online, with any photos.'**
  String get savedOfflineItemHelp;

  /// No description provided for @waitingToSync.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get waitingToSync;

  /// No description provided for @waitingToSyncHelp.
  ///
  /// In en, this message translates to:
  /// **'These were saved on this phone without a connection. They are sent automatically when you are back online.'**
  String get waitingToSyncHelp;

  /// No description provided for @syncPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get syncPayments;

  /// No description provided for @syncExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get syncExpenses;

  /// No description provided for @syncRepairs.
  ///
  /// In en, this message translates to:
  /// **'Repairs'**
  String get syncRepairs;

  /// No description provided for @allSynced.
  ///
  /// In en, this message translates to:
  /// **'Everything is synced'**
  String get allSynced;

  /// No description provided for @syncedSome.
  ///
  /// In en, this message translates to:
  /// **'Sent {sent}. {left} still waiting.'**
  String syncedSome(int sent, int left);

  /// No description provided for @photosCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String photosCount(int count);

  /// No description provided for @discardItemConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard this entry that was never sent? Its photos are deleted too.'**
  String get discardItemConfirm;

  /// No description provided for @rentNoticeHint.
  ///
  /// In en, this message translates to:
  /// **'An increase needs {days} days\' written notice: earliest start {date}.'**
  String rentNoticeHint(int days, String date);

  /// No description provided for @tenantAgreedInWriting.
  ///
  /// In en, this message translates to:
  /// **'Tenant agreed in writing'**
  String get tenantAgreedInWriting;

  /// No description provided for @tenantAgreedHelp.
  ///
  /// In en, this message translates to:
  /// **'Allows an earlier start. Keep the signed agreement.'**
  String get tenantAgreedHelp;

  /// No description provided for @textTenantAboutRent.
  ///
  /// In en, this message translates to:
  /// **'Text the tenant'**
  String get textTenantAboutRent;

  /// No description provided for @textTenantAboutRentHelp.
  ///
  /// In en, this message translates to:
  /// **'Sends the new rent and start date now, and a reminder a week before.'**
  String get textTenantAboutRentHelp;

  /// No description provided for @rentChangeUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get rentChangeUpcoming;

  /// No description provided for @rentNoticeGiven.
  ///
  /// In en, this message translates to:
  /// **'{days} days\' notice'**
  String rentNoticeGiven(int days);

  /// No description provided for @tenantTexted.
  ///
  /// In en, this message translates to:
  /// **'Tenant texted'**
  String get tenantTexted;

  /// No description provided for @rentNoticeLetter.
  ///
  /// In en, this message translates to:
  /// **'Notice letter'**
  String get rentNoticeLetter;

  /// No description provided for @rentNoticeLetterHelp.
  ///
  /// In en, this message translates to:
  /// **'Print it, have the tenant sign, and keep a copy.'**
  String get rentNoticeLetterHelp;

  /// No description provided for @cancelRentChange.
  ///
  /// In en, this message translates to:
  /// **'Cancel change'**
  String get cancelRentChange;

  /// No description provided for @cancelRentChangeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this rent change? The rent stays as it is.'**
  String get cancelRentChangeConfirm;

  /// No description provided for @cancelRentChangeNotified.
  ///
  /// In en, this message translates to:
  /// **'Cancel this rent change? The tenant was told, so they will get a text that it is cancelled.'**
  String get cancelRentChangeNotified;

  /// No description provided for @keepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get keepIt;

  /// No description provided for @rentChangeCancelled.
  ///
  /// In en, this message translates to:
  /// **'Rent change cancelled'**
  String get rentChangeCancelled;

  /// No description provided for @unitHistory.
  ///
  /// In en, this message translates to:
  /// **'Unit history'**
  String get unitHistory;

  /// No description provided for @unitTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get unitTimeline;

  /// No description provided for @unitThisYear.
  ///
  /// In en, this message translates to:
  /// **'This year ({year})'**
  String unitThisYear(int year);

  /// No description provided for @occupancy.
  ///
  /// In en, this message translates to:
  /// **'Occupancy'**
  String get occupancy;

  /// No description provided for @daysEmpty.
  ///
  /// In en, this message translates to:
  /// **'Days empty'**
  String get daysEmpty;

  /// No description provided for @rentLostToVacancy.
  ///
  /// In en, this message translates to:
  /// **'Rent lost while empty'**
  String get rentLostToVacancy;

  /// No description provided for @repairCosts.
  ///
  /// In en, this message translates to:
  /// **'Repair costs'**
  String get repairCosts;

  /// No description provided for @currentRentLabel.
  ///
  /// In en, this message translates to:
  /// **'Current rent'**
  String get currentRentLabel;

  /// No description provided for @tenantsSoFar.
  ///
  /// In en, this message translates to:
  /// **'Tenants so far'**
  String get tenantsSoFar;

  /// No description provided for @averageStay.
  ///
  /// In en, this message translates to:
  /// **'Average stay'**
  String get averageStay;

  /// No description provided for @monthsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String monthsCount(int count);

  /// No description provided for @repairCostsAllTime.
  ///
  /// In en, this message translates to:
  /// **'Repair costs (all time)'**
  String get repairCostsAllTime;

  /// No description provided for @trackedSince.
  ///
  /// In en, this message translates to:
  /// **'Counted from {date}, when the unit was added.'**
  String trackedSince(String date);

  /// No description provided for @vacancyUnpricedHelp.
  ///
  /// In en, this message translates to:
  /// **'Part of the empty time has no rent to price it: the unit was never let or listed.'**
  String get vacancyUnpricedHelp;

  /// No description provided for @vacancyUnpriced.
  ///
  /// In en, this message translates to:
  /// **'No rent to price it'**
  String get vacancyUnpriced;

  /// No description provided for @eventLeaseStarted.
  ///
  /// In en, this message translates to:
  /// **'{tenant} moved in'**
  String eventLeaseStarted(String tenant);

  /// No description provided for @eventRent.
  ///
  /// In en, this message translates to:
  /// **'Rent {amount}'**
  String eventRent(String amount);

  /// No description provided for @eventLeaseEnded.
  ///
  /// In en, this message translates to:
  /// **'{tenant} left'**
  String eventLeaseEnded(String tenant);

  /// No description provided for @eventEndedEarly.
  ///
  /// In en, this message translates to:
  /// **'Ended early'**
  String get eventEndedEarly;

  /// No description provided for @eventRentChanged.
  ///
  /// In en, this message translates to:
  /// **'Rent {from} → {to}'**
  String eventRentChanged(String from, String to);

  /// No description provided for @eventEmptySince.
  ///
  /// In en, this message translates to:
  /// **'Empty for {days} days so far'**
  String eventEmptySince(int days);

  /// No description provided for @eventEmptyFor.
  ///
  /// In en, this message translates to:
  /// **'Empty for {days} days'**
  String eventEmptyFor(int days);

  /// No description provided for @eventUntil.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String eventUntil(String date);

  /// No description provided for @eventLost.
  ///
  /// In en, this message translates to:
  /// **'{amount} lost'**
  String eventLost(String amount);

  /// No description provided for @vacancyTitle.
  ///
  /// In en, this message translates to:
  /// **'Empty units'**
  String get vacancyTitle;

  /// No description provided for @daysEmptyCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day empty} other{{count} days empty}}'**
  String daysEmptyCount(int count);

  /// No description provided for @occupancyValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}% occupied'**
  String occupancyValue(String percent);

  /// No description provided for @vacancyHowCounted.
  ///
  /// In en, this message translates to:
  /// **'Rent lost = days empty × monthly rent ÷ 30, using the rent of the next tenant, the last tenant, or the listing.'**
  String get vacancyHowCounted;

  /// No description provided for @vacancyUnpricedUnits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unit was never let or listed, so it isn\'t priced.} other{{count} units were never let or listed, so they aren\'t priced.}}'**
  String vacancyUnpricedUnits(int count);

  /// No description provided for @emptySinceDate.
  ///
  /// In en, this message translates to:
  /// **'empty since {date}'**
  String emptySinceDate(String date);

  /// No description provided for @dashboardVacancyLost.
  ///
  /// In en, this message translates to:
  /// **'Rent lost to empty units this year'**
  String get dashboardVacancyLost;

  /// No description provided for @paymentRecord.
  ///
  /// In en, this message translates to:
  /// **'Payment record'**
  String get paymentRecord;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good payer'**
  String get ratingGood;

  /// No description provided for @ratingFair.
  ///
  /// In en, this message translates to:
  /// **'Sometimes late'**
  String get ratingFair;

  /// No description provided for @ratingPoor.
  ///
  /// In en, this message translates to:
  /// **'Often late'**
  String get ratingPoor;

  /// No description provided for @ratingNew.
  ///
  /// In en, this message translates to:
  /// **'Too new to rate'**
  String get ratingNew;

  /// No description provided for @ratingNewHelp.
  ///
  /// In en, this message translates to:
  /// **'A rating shows once 3 months of rent are due.'**
  String get ratingNewHelp;

  /// No description provided for @onTimePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% on time'**
  String onTimePercent(String percent);

  /// No description provided for @averageDaysLate.
  ///
  /// In en, this message translates to:
  /// **'late payments {days} days late on average'**
  String averageDaysLate(int days);

  /// No description provided for @paidOnTime.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get paidOnTime;

  /// No description provided for @paidLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get paidLate;

  /// No description provided for @notPaid.
  ///
  /// In en, this message translates to:
  /// **'Not paid'**
  String get notPaid;

  /// No description provided for @lastMonths.
  ///
  /// In en, this message translates to:
  /// **'Last {count} months'**
  String lastMonths(int count);

  /// No description provided for @daysLateCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day late} other{{count} days late}}'**
  String daysLateCount(int count);

  /// No description provided for @owesNow.
  ///
  /// In en, this message translates to:
  /// **'Owes {amount} now'**
  String owesNow(String amount);

  /// No description provided for @tenantSince.
  ///
  /// In en, this message translates to:
  /// **'Tenant since {date}'**
  String tenantSince(String date);

  /// No description provided for @leasesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lease} other{{count} leases}}'**
  String leasesCount(int count);

  /// No description provided for @paymentRecordHowCounted.
  ///
  /// In en, this message translates to:
  /// **'Counts rent months already due. On time means fully paid within {days} days of the due date.'**
  String paymentRecordHowCounted(int days);

  /// No description provided for @privateNotes.
  ///
  /// In en, this message translates to:
  /// **'Private notes'**
  String get privateNotes;

  /// No description provided for @privateNotesHelp.
  ///
  /// In en, this message translates to:
  /// **'Only you see these. Add anything worth remembering.'**
  String get privateNotesHelp;

  /// No description provided for @privateNotesShared.
  ///
  /// In en, this message translates to:
  /// **'Only you see these, but the tenant gets them if they ask for their data. Keep them factual.'**
  String get privateNotesShared;

  /// No description provided for @rentedBefore.
  ///
  /// In en, this message translates to:
  /// **'Rented before'**
  String get rentedBefore;

  /// No description provided for @remindAllWhoOwe.
  ///
  /// In en, this message translates to:
  /// **'Remind everyone who owes'**
  String get remindAllWhoOwe;

  /// No description provided for @remindWhoOwes.
  ///
  /// In en, this message translates to:
  /// **'Remind who owes for {month}'**
  String remindWhoOwes(String month);

  /// No description provided for @nobodyOwes.
  ///
  /// In en, this message translates to:
  /// **'Nobody owes rent for this month.'**
  String get nobodyOwes;

  /// No description provided for @owedByCount.
  ///
  /// In en, this message translates to:
  /// **'{amount} owed by {count, plural, =1{1 tenant} other{{count} tenants}}'**
  String owedByCount(String amount, int count);

  /// No description provided for @sampleMessage.
  ///
  /// In en, this message translates to:
  /// **'Message they\'ll get'**
  String get sampleMessage;

  /// No description provided for @skipOptedOut.
  ///
  /// In en, this message translates to:
  /// **'turned reminders off'**
  String get skipOptedOut;

  /// No description provided for @skipRemindedToday.
  ///
  /// In en, this message translates to:
  /// **'already reminded today'**
  String get skipRemindedToday;

  /// No description provided for @skipNoTenant.
  ///
  /// In en, this message translates to:
  /// **'no tenant'**
  String get skipNoTenant;

  /// No description provided for @remindersQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Texts asked for between 9 pm and 7 am go out at 7 am.'**
  String get remindersQuietHours;

  /// No description provided for @sendRemindersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nobody selected} =1{Send 1 reminder} other{Send {count} reminders}}'**
  String sendRemindersCount(int count);

  /// No description provided for @sendRemindersConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Text 1 tenant now?} other{Text {count} tenants now?}}'**
  String sendRemindersConfirm(int count);

  /// No description provided for @remindersSent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No reminders sent} =1{1 reminder sent} other{{count} reminders sent}}'**
  String remindersSent(int count);

  /// No description provided for @paidThrough.
  ///
  /// In en, this message translates to:
  /// **'Rent is paid up to'**
  String get paidThrough;

  /// No description provided for @paidThroughHelp.
  ///
  /// In en, this message translates to:
  /// **'Rent up to this month won\'t count as debt. If they paid further ahead, record that as a payment afterwards.'**
  String get paidThroughHelp;

  /// No description provided for @paidThroughNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing paid yet'**
  String get paidThroughNone;

  /// No description provided for @setupDoFirst.
  ///
  /// In en, this message translates to:
  /// **'Do step {step} first.'**
  String setupDoFirst(int step);

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String showAll(int count);

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log out of this phone? You need an SMS code to come back in.'**
  String get logoutConfirm;

  /// No description provided for @logoutUnsent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry has} other{{count} entries have}} not been sent yet. Logging out deletes them for good. Connect to the internet and send them first.'**
  String logoutUnsent(int count);

  /// No description provided for @logoutAnyway.
  ///
  /// In en, this message translates to:
  /// **'Delete and log out'**
  String get logoutAnyway;

  /// No description provided for @editMeter.
  ///
  /// In en, this message translates to:
  /// **'Edit meter'**
  String get editMeter;

  /// No description provided for @deleteMeter.
  ///
  /// In en, this message translates to:
  /// **'Delete meter'**
  String get deleteMeter;

  /// No description provided for @deleteMeterConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}? A meter with bills can\'t be deleted until its bills are removed.'**
  String deleteMeterConfirm(String name);

  /// No description provided for @removeBill.
  ///
  /// In en, this message translates to:
  /// **'Remove bill'**
  String get removeBill;

  /// No description provided for @removeBillConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this bill of {amount}? Each tenant\'s share comes off what they owe. Tenants who already got an SMS won\'t be told, so let them know.'**
  String removeBillConfirm(String amount);

  /// No description provided for @removeDraft.
  ///
  /// In en, this message translates to:
  /// **'Remove draft lease'**
  String get removeDraft;

  /// No description provided for @removeDraftConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this draft lease? Use this if the renter changed their mind. You can then rent out or advertise the unit again.'**
  String get removeDraftConfirm;

  /// No description provided for @editListing.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get editListing;

  /// No description provided for @closeListingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Close this listing? People with the link can no longer apply. To advertise again you create a new listing.'**
  String get closeListingConfirm;

  /// No description provided for @saveAndAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Save and add another'**
  String get saveAndAddAnother;

  /// No description provided for @unitAdded.
  ///
  /// In en, this message translates to:
  /// **'{unit} added.'**
  String unitAdded(String unit);

  /// No description provided for @doneAdding.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneAdding;

  /// No description provided for @leasePastEnd.
  ///
  /// In en, this message translates to:
  /// **'Term is over'**
  String get leasePastEnd;

  /// No description provided for @leasePastEndHelp.
  ///
  /// In en, this message translates to:
  /// **'The term is over, so no new rent is charged. Renew it, or record the move-out if the tenant has left.'**
  String get leasePastEndHelp;

  /// No description provided for @endDatePassed.
  ///
  /// In en, this message translates to:
  /// **'This date has passed, so no rent will be charged after it. Choose a later date if the tenant is still there.'**
  String get endDatePassed;

  /// No description provided for @endDateExtended.
  ///
  /// In en, this message translates to:
  /// **'The first {years} years have passed, so this is the end of the term running now. Change it if your contract says something else.'**
  String endDateExtended(int years);

  /// No description provided for @ofAmount.
  ///
  /// In en, this message translates to:
  /// **'of {amount}'**
  String ofAmount(String amount);

  /// No description provided for @stillOwing.
  ///
  /// In en, this message translates to:
  /// **'Still owing'**
  String get stillOwing;

  /// No description provided for @yourBuildings.
  ///
  /// In en, this message translates to:
  /// **'Your buildings'**
  String get yourBuildings;

  /// No description provided for @remind.
  ///
  /// In en, this message translates to:
  /// **'Remind'**
  String get remind;

  /// No description provided for @remindTenant.
  ///
  /// In en, this message translates to:
  /// **'Remind {name}'**
  String remindTenant(String name);

  /// No description provided for @keepAnEyeOn.
  ///
  /// In en, this message translates to:
  /// **'Keep an eye on'**
  String get keepAnEyeOn;

  /// No description provided for @paidOfUnits.
  ///
  /// In en, this message translates to:
  /// **'{paid} of {total} have paid'**
  String paidOfUnits(int paid, int total);

  /// No description provided for @unitOwing.
  ///
  /// In en, this message translates to:
  /// **'Owing'**
  String get unitOwing;

  /// No description provided for @viewLease.
  ///
  /// In en, this message translates to:
  /// **'View lease'**
  String get viewLease;

  /// No description provided for @whoPaid.
  ///
  /// In en, this message translates to:
  /// **'Who paid?'**
  String get whoPaid;

  /// No description provided for @findTenant.
  ///
  /// In en, this message translates to:
  /// **'Find a tenant'**
  String get findTenant;

  /// No description provided for @findTenantOrUnit.
  ///
  /// In en, this message translates to:
  /// **'Find a tenant or unit'**
  String get findTenantOrUnit;

  /// No description provided for @noActiveLeases.
  ///
  /// In en, this message translates to:
  /// **'No active leases yet. Add a lease to a vacant unit first.'**
  String get noActiveLeases;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'Nobody matches that search.'**
  String get noMatches;

  /// No description provided for @welcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Know who has paid, door by door'**
  String get welcomeHeadline;

  /// No description provided for @saveAmount.
  ///
  /// In en, this message translates to:
  /// **'Save {amount}'**
  String saveAmount(String amount);

  /// No description provided for @payer.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get payer;

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'Days left'**
  String get daysLeft;

  /// No description provided for @rentShort.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get rentShort;

  /// No description provided for @depositShort.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get depositShort;

  /// No description provided for @receivedFrom.
  ///
  /// In en, this message translates to:
  /// **'Received from {name}'**
  String receivedFrom(String name);

  /// No description provided for @reportKept.
  ///
  /// In en, this message translates to:
  /// **'Kept'**
  String get reportKept;

  /// No description provided for @reportCosts.
  ///
  /// In en, this message translates to:
  /// **'Costs'**
  String get reportCosts;

  /// No description provided for @receiptFor.
  ///
  /// In en, this message translates to:
  /// **'For'**
  String get receiptFor;

  /// No description provided for @receiptHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get receiptHome;

  /// No description provided for @receiptNo.
  ///
  /// In en, this message translates to:
  /// **'Receipt number'**
  String get receiptNo;

  /// No description provided for @callTenant.
  ///
  /// In en, this message translates to:
  /// **'Call tenant'**
  String get callTenant;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['am', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
