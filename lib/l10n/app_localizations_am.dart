// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appName => 'ኪራይ';

  @override
  String get loginTitle => 'በስልክዎ ይግቡ';

  @override
  String get loginSubtitle => 'ባለ 6 አሃዝ ኮድ በኤስኤምኤስ እንልክልዎታለን።';

  @override
  String get phoneLabel => 'ስልክ ቁጥር';

  @override
  String get phoneHint => '09XX XXX XXX';

  @override
  String get phoneInvalid => 'የኢትዮጵያ ሞባይል ቁጥር ያስገቡ፤ ለምሳሌ 0911 234 567።';

  @override
  String get sendCode => 'ኮድ ላክ';

  @override
  String get codeTitle => 'ኮዱን ያስገቡ';

  @override
  String codeSentTo(String phone) {
    return 'ወደ $phone ኮድ ልከናል።';
  }

  @override
  String get codeLabel => 'ባለ 6 አሃዝ ኮድ';

  @override
  String get codeInvalid => 'ባለ 6 አሃዙን ኮድ ያስገቡ።';

  @override
  String get verify => 'ግባ';

  @override
  String get resendCode => 'አዲስ ኮድ ላክ';

  @override
  String get changeNumber => 'ቁጥር ቀይር';

  @override
  String get navDashboard => 'መነሻ';

  @override
  String get navProperties => 'ቤቶች';

  @override
  String get navTenants => 'ተከራዮች';

  @override
  String get navReports => 'ሪፖርቶች';

  @override
  String get navSettings => 'ቅንብሮች';

  @override
  String dashboardWelcome(String name) {
    return 'እንኳን ደህና መጡ፣ $name';
  }

  @override
  String get dashboardWelcomeNoName => 'እንኳን ደህና መጡ';

  @override
  String get dashboardVacant => 'ባዶ';

  @override
  String get propertiesEmpty => 'እስካሁን ንብረት የለም። ለመጀመር ግቢዎን ወይም ሕንፃዎን ያክሉ።';

  @override
  String get addProperty => 'ንብረት ጨምር';

  @override
  String get propertyName => 'ስም';

  @override
  String get propertyNameHint => 'ለምሳሌ የቦሌ ግቢ';

  @override
  String get subCity => 'ክፍለ ከተማ';

  @override
  String get woreda => 'ወረዳ';

  @override
  String get address => 'አድራሻ';

  @override
  String unitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ቤቶች',
      one: '1 ቤት',
      zero: 'ቤት የለም',
    );
    return '$_temp0';
  }

  @override
  String vacantCount(int count) {
    return '$count ባዶ';
  }

  @override
  String get unitsEmpty => 'እስካሁን ቤት የለም። የሚያከራዩዋቸውን ክፍሎች ወይም አፓርታማዎች ያክሉ።';

  @override
  String get addUnit => 'ቤት ጨምር';

  @override
  String get unitLabel => 'መለያ';

  @override
  String get unitLabelHint => 'ለምሳሌ ክፍል 3 ወይም አፓርታማ 2B';

  @override
  String get bedrooms => 'መኝታ ክፍሎች';

  @override
  String get statusVacant => 'ባዶ';

  @override
  String get tenantsEmpty => 'እስካሁን ተከራይ የለም።';

  @override
  String get addTenant => 'ተከራይ ጨምር';

  @override
  String get searchTenants => 'በስም ወይም በስልክ ይፈልጉ';

  @override
  String get fullName => 'ሙሉ ስም';

  @override
  String get idNumber => 'የመታወቂያ ቁጥር (አማራጭ)';

  @override
  String get idNumberHelp => 'የውል ቅጹ ከፈለገው ብቻ።';

  @override
  String get privacyNoticeTitle => 'የግላዊነት ማሳሰቢያ';

  @override
  String get privacyNoticeBody =>
      'ለተከራዩ ይንገሩ፦ \"ስምዎ፣ ስልክዎ እና የውል መረጃዎ የኪራይ መዝገብ ለመያዝ ይቀመጣሉ። መረጃው በኢትዮጵያ ውስጥ ይቀመጣል፤ የቤቱ ባለቤቶችና ጠባቂያቸው ያዩታል። መልዕክቶች በኤስኤምኤስ፣ ወይም ከመረጡ በቴሌግራም ይላካሉ። ቅጂ፣ እርማት፣ ወይም ውሉ ካበቃ በኋላ እንዲወገድ መጠየቅ ይችላሉ።\"';

  @override
  String get privacyNoticeConfirm => 'ስለዚህ ማሳሰቢያ ለተከራዩ ነግሬዋለሁ';

  @override
  String get privacyNoticeRequired => 'ተከራዩ ስለ ግላዊነት ማሳሰቢያው እንደተነገረው ያረጋግጡ።';

  @override
  String get save => 'አስቀምጥ';

  @override
  String get cancel => 'ተው';

  @override
  String get delete => 'ሰርዝ';

  @override
  String get retry => 'እንደገና ሞክር';

  @override
  String get required => 'ያስፈልጋል';

  @override
  String get genericError => 'ችግር ተፈጥሯል። እባክዎ እንደገና ይሞክሩ።';

  @override
  String get networkError => 'ግንኙነት የለም። ኢንተርኔትዎን አረጋግጠው እንደገና ይሞክሩ።';

  @override
  String get language => 'ቋንቋ';

  @override
  String get calendar => 'የቀን አቆጣጠር';

  @override
  String get calendarEthiopian => 'ኢትዮጵያ';

  @override
  String get calendarGregorian => 'ግሪጎሪያን';

  @override
  String get logout => 'ውጣ';

  @override
  String get disclaimer => 'የመዝገብ መያዣ መሳሪያ ነው እንጂ የሕግ ወይም የግብር ምክር አይደለም።';

  @override
  String get navRent => 'ክፍያዎች';

  @override
  String get addLease => 'ውል ፍጠር';

  @override
  String get leaseTitle => 'ውል';

  @override
  String leaseFor(String unit) {
    return 'የ$unit ውል';
  }

  @override
  String get tenant => 'ተከራይ';

  @override
  String get selectTenant => 'ተከራይ ይምረጡ';

  @override
  String get newTenant => 'አዲስ ተከራይ';

  @override
  String get noTenantsYet => 'እስካሁን ተከራይ የለም። መጀመሪያ ተከራዩን ያክሉ።';

  @override
  String get startDate => 'የመጀመሪያ ቀን';

  @override
  String get endDate => 'የማብቂያ ቀን';

  @override
  String endDateHelp(int years) {
    return 'ውል ቢያንስ $years ዓመት ነው (የአዲስ አበባ መመሪያ)።';
  }

  @override
  String endDateTooEarly(String date) {
    return 'የማብቂያ ቀኑ $date ወይም ከዚያ በኋላ መሆን አለበት።';
  }

  @override
  String get monthlyRent => 'ወርሃዊ ኪራይ (ብር)';

  @override
  String get deposit => 'ማስያዣ (ብር)';

  @override
  String depositTooHigh(String max) {
    return 'ማስያዣው ከ$max መብለጥ አይችልም።';
  }

  @override
  String get cashNotAllowed => 'በዚህ ቀን የሚከፈል ኪራይ በጥሬ ገንዘብ ሊሆን አይችልም።';

  @override
  String get dueDay => 'ኪራይ የሚከፈልበት ቀን';

  @override
  String get dueDayHelp => 'ኪራይ የሚከፈልበት የወሩ ቀን።';

  @override
  String dueDayGregorian(String date) {
    return 'በግሪጎሪያን ወር ያለው ቀን። ለምሳሌ፦ $date።';
  }

  @override
  String dueDayValue(int day, String date) {
    return 'በግሪጎሪያን ወር ቀን $day (ቀጣይ፦ $date)';
  }

  @override
  String get conditionNotes => 'የቤቱ ሁኔታ';

  @override
  String get conditionNotesHint => 'ግድግዳ፣ ወለል፣ እቃዎች፣ ቆጣሪዎች፣ የተሰጡ ቁልፎች…';

  @override
  String get registeredOn => 'በወረዳ የተመዘገበበት ቀን';

  @override
  String get notRegistered => 'ገና አልተመዘገበም';

  @override
  String get amountInvalid => 'መጠኑን በብር ያስገቡ።';

  @override
  String get leaseActive => 'የሚሰራ';

  @override
  String get leaseEnded => 'ያበቃ';

  @override
  String get leaseDraft => 'ረቂቅ';

  @override
  String endsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'በ$days ቀናት ውስጥ ያበቃል',
      one: 'ነገ ያበቃል',
      zero: 'ዛሬ ያበቃል',
    );
    return '$_temp0';
  }

  @override
  String endedOn(String date) {
    return '$date ላይ አብቅቷል';
  }

  @override
  String missingLeaseFields(String fields) {
    return 'ለመመሪያው የጎደለ፦ $fields';
  }

  @override
  String get missingLandlordName => 'ስምዎ (ቅንብሮች)';

  @override
  String get missingTenantAddress => 'የተከራይ አድራሻ';

  @override
  String get missingConditionNotes => 'የቤቱ ሁኔታ';

  @override
  String get balanceCharged => 'የተጠየቀ';

  @override
  String get balancePaid => 'የተከፈለ';

  @override
  String get balanceOutstanding => 'ቀሪ';

  @override
  String get rentHistory => 'የኪራይ ለውጦች';

  @override
  String rentChangeLine(String from, String to, String date, String cap) {
    return '$from → $to ከ$date ጀምሮ (ጣሪያ $cap%)';
  }

  @override
  String get changeRent => 'ኪራይ ቀይር';

  @override
  String get newRent => 'አዲስ ወርሃዊ ኪራይ (ብር)';

  @override
  String get effectiveDate => 'ከዚህ ቀን ጀምሮ';

  @override
  String currentRent(String amount) {
    return 'የአሁኑ ኪራይ፦ $amount';
  }

  @override
  String aboveCap(String cap, String max) {
    return 'ከዓመታዊው $cap% ጣሪያ በላይ ነው። ከፍተኛው የሚፈቀደው $max ነው።';
  }

  @override
  String withinCap(String percent, String cap) {
    return 'የ$percent% ጭማሪ (ጣሪያ $cap%)።';
  }

  @override
  String get charges => 'የኪራይ መርሃ ግብር';

  @override
  String get chargesEmpty => 'ለዚህ ወር የሚከፈል ኪራይ የለም።';

  @override
  String get statusDue => 'የሚከፈል';

  @override
  String get statusPartial => 'በከፊል የተከፈለ';

  @override
  String get statusPaid => 'የተከፈለ';

  @override
  String get statusLate => 'የዘገየ';

  @override
  String daysLate(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ቀናት ዘግይቷል',
      one: '1 ቀን ዘግይቷል',
      zero: '0 ቀናት ዘግይቷል',
    );
    return '$_temp0';
  }

  @override
  String dueOn(String date) {
    return 'የሚከፈልበት $date';
  }

  @override
  String get filterAll => 'ሁሉም';

  @override
  String get filterUnpaid => 'ያልተከፈለ';

  @override
  String get monthOutstanding => 'ቀሪ';

  @override
  String get confirm => 'አረጋግጥ';

  @override
  String get logPayment => 'ክፍያ መዝግብ';

  @override
  String get amountPaid => 'የተከፈለ መጠን (ብር)';

  @override
  String get paidOn => 'የተከፈለበት ቀን';

  @override
  String get paymentHow => 'የክፍያ ዘዴ';

  @override
  String get paymentMethod => 'የክፍያ ዘዴ';

  @override
  String get methodCash => 'ጥሬ ገንዘብ';

  @override
  String get methodTelebirr => 'ቴሌብር';

  @override
  String get methodBank => 'ባንክ';

  @override
  String get methodChapa => 'ቻፓ';

  @override
  String get reference => 'የግብይት ማጣቀሻ ቁጥር';

  @override
  String get referenceHelp => 'ከቴሌብር ኤስኤምኤስ ወይም ከባንክ ደረሰኝ።';

  @override
  String get notes => 'ማስታወሻ (አማራጭ)';

  @override
  String quickBalance(String amount) {
    return 'ቀሪ $amount';
  }

  @override
  String quickMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ወራት',
      one: '1 ወር',
      zero: '0 ወራት',
    );
    return '$_temp0';
  }

  @override
  String get paymentSaved => 'ክፍያው ተመዝግቧል';

  @override
  String receiptNumber(String number) {
    return 'ደረሰኝ $number';
  }

  @override
  String get smsQueued => 'ደረሰኝ ለተከራዩ በኤስኤምኤስ ተልኳል።';

  @override
  String get shareReceipt => 'የደረሰኝ ሊንክ አጋራ';

  @override
  String get done => 'ጨርስ';

  @override
  String get payments => 'ክፍያዎች';

  @override
  String get paymentsEmpty => 'እስካሁን የተመዘገበ ክፍያ የለም።';

  @override
  String get removePayment => 'ክፍያውን ሰርዝ';

  @override
  String removePaymentConfirm(String amount) {
    return 'ይህ የ$amount ክፍያ ይሰረዝ? የሸፈናቸው ወራት እንደገና ያልተከፈሉ ይሆናሉ።';
  }

  @override
  String get dashboardCollected => 'በዚህ ወር የተሰበሰበ';

  @override
  String get dashboardOutstanding => 'ቀሪ ዕዳ';

  @override
  String get dashboardLateTenants => 'የዘገዩ ተከራዮች';

  @override
  String get dashboardOpenRepairs => 'ክፍት ጥገናዎች';

  @override
  String get dashboardLeasesEnding => 'በ60 ቀናት የሚያበቁ ውሎች';

  @override
  String get smsReminders => 'የኪራይ ማሳሰቢያ በኤስኤምኤስ';

  @override
  String get smsRemindersHelp => 'ከመክፈያ ቀኑ 3 ቀን በፊት እና በዕለቱ ለተከራዮች ይላካል።';

  @override
  String get navRepairs => 'ጥገና';

  @override
  String get repairsEmpty => 'እዚህ ጥገና የለም።';

  @override
  String get repairActive => 'ክፍት';

  @override
  String get repairOpen => 'አዲስ';

  @override
  String get repairInProgress => 'እየተሰራ';

  @override
  String get repairDone => 'የተጠናቀቀ';

  @override
  String get addRepair => 'ጥገና መዝግብ';

  @override
  String get repairTitle => 'የሚጠገነው';

  @override
  String get repairCategory => 'አይነት';

  @override
  String get repairDescription => 'ዝርዝር (አማራጭ)';

  @override
  String get repairUnit => 'ቤት';

  @override
  String get repairFromTenant => 'ከተከራይ';

  @override
  String repairOpenedOn(String date) {
    return 'የተገለጸበት $date';
  }

  @override
  String repairClosedOn(String date) {
    return 'የተጠናቀቀበት $date';
  }

  @override
  String get addPhoto => 'ፎቶ ጨምር';

  @override
  String get takePhoto => 'ካሜራ';

  @override
  String get choosePhoto => 'ጋለሪ';

  @override
  String get photos => 'ፎቶዎች';

  @override
  String get startRepair => 'ስራ ጀምር';

  @override
  String get finishRepair => 'ተጠናቋል በል';

  @override
  String get reopenRepair => 'እንደገና ክፈት';

  @override
  String get repairNote => 'ለተከራዩ ማስታወሻ (አማራጭ)';

  @override
  String get repairNoteHint => 'ለምሳሌ ቧንቧ ሰራተኛ 9 ሰዓት ይመጣል';

  @override
  String get notifyTenantSms => 'ለተከራዩ በኤስኤምኤስ አሳውቅ';

  @override
  String get categoryWater => 'የውሃ አቅርቦት';

  @override
  String get categoryElectric => 'መብራት / ኤሌክትሪክ';

  @override
  String get categoryPlumbing => 'ቧንቧ / መፍሰስ';

  @override
  String get categoryDoorLock => 'በር ወይም ቁልፍ';

  @override
  String get categoryRoof => 'ጣሪያ ወይም ኮርኒስ';

  @override
  String get categoryAppliance => 'የቤት እቃ';

  @override
  String get categoryOther => 'ሌላ';

  @override
  String get repairLink => 'የተከራይ የጥገና ሊንክ';

  @override
  String get repairLinkHelp => 'ተከራዩ ያለ መተግበሪያ ጥገናን ከፎቶ ጋር እዚህ ማሳወቅ ይችላል።';

  @override
  String get sendRepairLink => 'በኤስኤምኤስ ላክ';

  @override
  String get shareRepairLink => 'አጋራ';

  @override
  String get resetRepairLink => 'አዲስ ሊንክ';

  @override
  String get resetRepairLinkConfirm => 'አዲስ ሊንክ ይፈጠር? የድሮው ሊንክ መስራት ያቆማል።';

  @override
  String get repairLinkSent => 'የጥገና ሊንኩ ለተከራዩ ተልኳል።';

  @override
  String reportPayments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ክፍያዎች',
      one: '1 ክፍያ',
      zero: 'ምንም ክፍያ የለም',
    );
    return '$_temp0';
  }

  @override
  String get reportByMonth => 'በወር';

  @override
  String get reportByProperty => 'በንብረት';

  @override
  String get reportByMethod => 'በክፍያ ዘዴ';

  @override
  String get reportNone => 'በዚህ ሩብ ዓመት የተቀበሉት ኪራይ የለም።';

  @override
  String get reportSharePdf => 'PDF አጋራ';

  @override
  String get reportDisclaimer =>
      'በመተግበሪያው የተመዘገበ የተቀበሉት ኪራይ ነው። የግብር ስሌት አይደለም፤ የሚከፍሉትን ከሂሳብ ባለሙያ ወይም ከግብር ቢሮ ያረጋግጡ።';

  @override
  String get previousQuarter => 'ያለፈው ሩብ ዓመት';

  @override
  String get nextQuarter => 'የሚቀጥለው ሩብ ዓመት';

  @override
  String get offlineBanner => 'ግንኙነት የለም። የተቀመጠ መረጃ እያሳየ ነው።';

  @override
  String pendingPaymentsBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ያልተላኩ መረጃዎች',
      one: '1 ያልተላከ መረጃ',
      zero: '0 ያልተላኩ መረጃዎች',
    );
    return '$_temp0';
  }

  @override
  String get syncNow => 'አሁን ላክ';

  @override
  String get notSynced => 'አልተላከም';

  @override
  String get savedOffline => 'በዚህ ስልክ ላይ ተቀምጧል';

  @override
  String get savedOfflineHelp =>
      'ግንኙነት የለም። ክፍያው ኢንተርኔት ሲመለስ በራሱ ይላካል። የኤስኤምኤስ ደረሰኙም ያኔ ይላካል።';

  @override
  String syncFailed(String error) {
    return 'መላክ አልተቻለም፦ $error';
  }

  @override
  String get discardPending => 'ተው';

  @override
  String get discardPendingConfirm => 'ያልተላከውን ይህን ክፍያ ይተዉት?';

  @override
  String get tenantExport => 'መረጃ ላክ';

  @override
  String get tenantAnonymize => 'የግል መረጃ አስወግድ';

  @override
  String tenantAnonymizeConfirm(String name) {
    return 'የ$name ስም፣ ስልክ፣ የመታወቂያ ቁጥር፣ አድራሻ እና የጥገና ፎቶዎች ይወገዱ? የክፍያ መጠኖች በመዝገብዎ ይቆያሉ። ይህ ሊቀለበስ አይችልም።';
  }

  @override
  String get tenantAnonymized => 'የግል መረጃው ተወግዷል።';

  @override
  String get sendFeedback => 'አስተያየት ይላኩ';

  @override
  String get sendFeedbackHelp => 'የተበላሸውን ወይም የጎደለውን ይንገሩን';

  @override
  String appVersion(String version) {
    return 'ስሪት $version';
  }

  @override
  String get telegram => 'ቴሌግራም';

  @override
  String get telegramConnected => 'ተገናኝቷል፦ የጥገና ማሳወቂያዎች በቴሌግራም ይመጣሉ';

  @override
  String get telegramNotConnected => 'ተከራይ ጥገና ሲያሳውቅ ማሳወቂያ ያግኙ';

  @override
  String get telegramConnect => 'ቴሌግራም ያገናኙ';

  @override
  String get telegramDisconnect => 'ቴሌግራም ያላቅቁ';

  @override
  String get telegramDisconnectConfirm => 'የቴሌግራም የጥገና ማሳወቂያዎች ይቁሙ?';

  @override
  String get telegramOpenHint => 'ቴሌግራም ይከፈታል። ለማገናኘት Start ይንኩ።';

  @override
  String get tenantOnTelegram => 'መልዕክቶችን በቴሌግራም ይቀበላል';

  @override
  String get voiceNotes => 'የድምፅ መልዕክቶች';

  @override
  String voiceNote(int number) {
    return 'የድምፅ መልዕክት $number';
  }

  @override
  String get sendReceipt => 'ለተከራዩ ደረሰኝ ላክ';

  @override
  String get sendReceiptHelp => 'ካገናኙ በቴሌግራም፣ ካልሆነ በኤስኤምኤስ';

  @override
  String get sharedMeters => 'የጋራ ቆጣሪዎች';

  @override
  String get sharedMetersEmpty =>
      'የጋራ ቆጣሪ የለም። የውሃ ወይም የመብራት ሂሳብ በቤቶች ለመከፋፈል ያክሉ።';

  @override
  String get addMeter => 'ቆጣሪ ጨምር';

  @override
  String get meterName => 'የቆጣሪ ስም';

  @override
  String get meterNameHint => 'ለምሳሌ ዋና የመብራት ቆጣሪ';

  @override
  String get kindElectricity => 'መብራት';

  @override
  String get kindWater => 'ውሃ';

  @override
  String get splitMethod => 'ሂሳቡ እንዴት ይከፈል';

  @override
  String get splitEqual => 'እኩል ድርሻ';

  @override
  String get splitPercent => 'ቋሚ መቶኛ';

  @override
  String get splitSubmeter => 'በንዑስ ቆጣሪ ንባብ';

  @override
  String get meterUnits => 'በዚህ ቆጣሪ ላይ ያሉ ቤቶች';

  @override
  String get sharePercent => 'ድርሻ %';

  @override
  String sharesTotal(String total) {
    return 'ድምር፦ $total% (100% መሆን አለበት)';
  }

  @override
  String get selectUnits => 'ቢያንስ አንድ ቤት ይምረጡ።';

  @override
  String get bills => 'ሂሳቦች';

  @override
  String get billsEmpty => 'እስካሁን የገባ ሂሳብ የለም።';

  @override
  String get enterBill => 'ሂሳብ አስገባ';

  @override
  String get billMonth => 'የወሩ ሂሳብ';

  @override
  String get billAmount => 'የሂሳቡ መጠን (ብር)';

  @override
  String get billDueDate => 'ተከራዮች የሚከፍሉበት ቀን';

  @override
  String get readings => 'ንባቦች';

  @override
  String get previousReading => 'ያለፈ';

  @override
  String get currentReading => 'የአሁኑ';

  @override
  String get billPhoto => 'የሂሳቡ ፎቶ';

  @override
  String get notifyTenants => 'ለተከራዮች ድርሻቸውን አሳውቅ';

  @override
  String get previewSplit => 'ክፍፍሉን ይመልከቱ';

  @override
  String get splitResult => 'ክፍፍል';

  @override
  String landlordShare(String amount) {
    return 'የእርስዎ ድርሻ (ባዶ ቤቶች)፦ $amount';
  }

  @override
  String get vacant => 'ባዶ';

  @override
  String get saveBill => 'ሂሳቡን አስቀምጥ';

  @override
  String get billSaved => 'ሂሳቡ ተቀምጧል። የእያንዳንዱ ተከራይ ድርሻ ከኪራዩ ጋር ተጨምሯል።';

  @override
  String get equipment => 'መሳሪያዎች';

  @override
  String get equipmentEmpty =>
      'እስካሁን መሳሪያ የለም። የጥገና ማሳሰቢያ ለማግኘት ጀነሬተር፣ የውሃ ታንከር ወይም ፓምፕ ያክሉ።';

  @override
  String get addEquipment => 'መሳሪያ ጨምር';

  @override
  String get equipmentKind => 'አይነት';

  @override
  String get kindGenerator => 'ጀነሬተር';

  @override
  String get kindWaterTank => 'የውሃ ታንከር';

  @override
  String get kindPump => 'ፓምፕ';

  @override
  String get kindOther => 'ሌላ';

  @override
  String get equipmentName => 'ስም';

  @override
  String get serviceEveryDays => 'በየስንት ቀኑ ጥገና';

  @override
  String get lastServiced => 'መጨረሻ የተጠገነበት';

  @override
  String get neverServiced => 'ገና አልተጠገነም';

  @override
  String nextService(String date) {
    return 'ቀጣይ ጥገና $date';
  }

  @override
  String get serviceOverdue => 'የጥገና ጊዜው አልፏል';

  @override
  String serviceDueIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ጥገና በ$days ቀናት ውስጥ',
      one: 'ጥገና ነገ',
      zero: 'ጥገና ዛሬ',
    );
    return '$_temp0';
  }

  @override
  String get logService => 'ጥገና መዝግብ';

  @override
  String get servicedOn => 'የተጠገነበት ቀን';

  @override
  String get serviceCost => 'ወጪ (ብር፣ አማራጭ)';

  @override
  String get serviceNotes => 'የተሰራው (አማራጭ)';

  @override
  String get dashboardServicesDue => 'የሚደርሱ ጥገናዎች';

  @override
  String get announce => 'ለተከራዮች መልዕክት ላክ';

  @override
  String get announcement => 'ለሁሉም ተከራዮች መልዕክት';

  @override
  String get announcementHint => 'ለምሳሌ ነገ ከ2 እስከ 6 ሰዓት ውሃ የለም።';

  @override
  String get announcementPreview => 'ከመላክዎ በፊት ያረጋግጡ';

  @override
  String announcementRecipients(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ተከራዮች',
      one: '1 ተከራይ',
      zero: '0 ተከራዮች',
    );
    return '$_temp0';
  }

  @override
  String announcementChannels(int telegram, int sms) {
    return '$telegram በቴሌግራም (በነጻ) · $sms በኤስኤምኤስ';
  }

  @override
  String announcementSms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ኤስኤምኤስ',
      one: '1 ኤስኤምኤስ',
      zero: 'ኤስኤምኤስ የለም',
    );
    return '$_temp0';
  }

  @override
  String announcementCost(String amount) {
    return 'ወደ $amount ገደማ';
  }

  @override
  String get announcementSend => 'ለሁሉም ላክ';

  @override
  String get announcementSent => 'መልዕክቱ ተልኳል።';

  @override
  String get utilityElectricity => 'መብራት';

  @override
  String get utilityWater => 'ውሃ';

  @override
  String get listings => 'የኪራይ ማስታወቂያዎች';

  @override
  String get listingsEmpty =>
      'እስካሁን ማስታወቂያ የለም። ባዶ ቤት ከፍተው “ይህን ቤት አስተዋውቅ” ይምረጡ።';

  @override
  String get listUnit => 'ይህን ቤት አስተዋውቅ';

  @override
  String get viewListing => 'ማስታወቂያውን ይመልከቱ';

  @override
  String get askingRent => 'የሚጠየቅ ኪራይ (ብር)';

  @override
  String get availableFrom => 'ዝግጁ የሚሆንበት';

  @override
  String get listingDescription => 'መግለጫ (አማራጭ)';

  @override
  String get listingDescriptionHint => 'ለምሳሌ ብርሃናማ፣ የውሃ ታንከር ያለው፣ ለዋና መንገድ ቅርብ';

  @override
  String get createListing => 'ማስታወቂያ ፍጠር';

  @override
  String get listingDraft => 'ረቂቅ';

  @override
  String get listingLive => 'ክፍት';

  @override
  String get listingClosed => 'ተዘግቷል';

  @override
  String get listingSuspended => 'ታግዷል';

  @override
  String get publish => 'ለ30 ቀን አትም';

  @override
  String get closeListing => 'ማስታወቂያውን ዝጋ';

  @override
  String get shareListing => 'ማስታወቂያውን አጋራ';

  @override
  String get copyLink => 'ሊንኩን ቅዳ';

  @override
  String get linkCopied => 'ሊንኩ ተቀድቷል።';

  @override
  String expiresOn(String date) {
    return 'እስከ $date ክፍት';
  }

  @override
  String rentAboveCap(String last, String cap, String max) {
    return 'ከሚፈቀደው ኪራይ በላይ ነው፦ ያለፈው ኪራይ $last ነበር፣ ከ$cap% ጣሪያ በኋላ ከፍተኛው $max ነው። በኪራይ ሕጉ የአዲስ ተከራይ ኪራይ ከእድሳት ኪራይ ጋር መመሳሰል አለበት።';
  }

  @override
  String rentWithinCap(String last, String max) {
    return 'ያለፈው ኪራይ $last፤ እስከ $max በዓመታዊ ጣሪያው ውስጥ ነው።';
  }

  @override
  String get applications => 'ማመልከቻዎች';

  @override
  String get applicationsEmpty => 'እስካሁን ማመልከቻ የለም። ለማግኘት ማስታወቂያውን ያጋሩ።';

  @override
  String get appNew => 'አዲስ';

  @override
  String get appShortlisted => 'የተመረጠ';

  @override
  String get appRejected => 'ያልተመረጠ';

  @override
  String get appApproved => 'የጸደቀ';

  @override
  String householdSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ሰዎች',
      one: '1 ሰው',
      zero: '0 ሰዎች',
    );
    return '$_temp0';
  }

  @override
  String moveInOn(String date) {
    return 'የሚገባበት $date';
  }

  @override
  String get call => 'ደውል';

  @override
  String get shortlist => 'ምረጥ';

  @override
  String get reject => 'አትቀበል';

  @override
  String get approve => 'አጽድቅ';

  @override
  String approveConfirm(String name) {
    return '$name ይጽደቅ? ይህ ተከራዩንና ረቂቅ ውል ይፈጥራል፣ ማስታወቂያውን ይዘጋል፣ ለሌሎቹ አመልካቾች ሌላ ሰው እንደተመረጠ በኤስኤምኤስ ይነግራል።';
  }

  @override
  String get leaseDraftBanner =>
      'ከጸደቀ ማመልከቻ የተፈጠረ ረቂቅ ውል። ኪራይ እንዲጀምር የቤቱን ሁኔታ ጨምረው ያስጀምሩት።';

  @override
  String get activateLease => 'ውሉን አስጀምር';

  @override
  String listingReports(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ጊዜ ሪፖርት ተደርጓል',
      one: 'አንድ ጊዜ ሪፖርት ተደርጓል',
      zero: '0 ጊዜ ሪፖርት ተደርጓል',
    );
    return '$_temp0';
  }

  @override
  String get addListingPhoto => 'ፎቶ ጨምር';

  @override
  String get onlineRent => 'የኦንላይን ኪራይ (ቻፓ)';

  @override
  String get onlineRentHelp =>
      'ተከራዮች በቴሌብር፣ በሲቢኢ ብር ወይም በባንክ ይከፍላሉ፤ ገንዘቡ ወደ ባንክ ሂሳብዎ ይገባል።';

  @override
  String get onlineRentOn => 'በርቷል፦ ተከራዮች በኦንላይን መክፈል ይችላሉ';

  @override
  String get onlineRentOff => 'ጠፍቷል';

  @override
  String get payoutAccount => 'ክፍያ የሚቀበሉበት የባንክ ሂሳብ';

  @override
  String get bank => 'ባንክ';

  @override
  String get accountName => 'የሂሳብ ባለቤት ስም';

  @override
  String get accountNumber => 'የሂሳብ ቁጥር';

  @override
  String get saveAccount => 'የባንክ ሂሳቡን አስቀምጥ';

  @override
  String get accountActive => 'ንቁ';

  @override
  String get accountPending => 'እየተዘጋጀ ነው…';

  @override
  String get accountFailed => 'ቻፓ ይህን ሂሳብ ማዘጋጀት አልቻለም። ዝርዝሩን ያረጋግጡ።';

  @override
  String get acceptOnlineRent => 'የኦንላይን ኪራይ ተቀበል';

  @override
  String onlineRentFee(String fee) {
    return 'ለእያንዳንዱ የኦንላይን ክፍያ፦ የእኛ ክፍያ $fee እና የቻፓ ክፍያ (1.5% ገደማ) ተቀንሶ ቀሪው ወደ ባንክዎ ይገባል።';
  }

  @override
  String get payLink => 'የተከራይ የክፍያ ሊንክ';

  @override
  String get payLinkHelp =>
      'ተከራዩ ኪራይን በኦንላይን እዚህ መክፈል ይችላል። በኪራይ ማሳሰቢያዎች ውስጥም ይካተታል።';

  @override
  String get sendPayLink => 'በኤስኤምኤስ ላክ';

  @override
  String get payLinkSent => 'የክፍያ ሊንኩ ለተከራዩ ተልኳል።';

  @override
  String get paidOnline => 'ኦንላይን';

  @override
  String get expenses => 'ወጪዎች';

  @override
  String get addExpense => 'ወጪ ይመዝግቡ';

  @override
  String get allProperties => 'ሁሉም ንብረቶች';

  @override
  String get expensesEmpty =>
      'እስካሁን ወጪ የለም። ለጥገና፣ ለመሬት ሊዝ፣ ለመብራት እና ውሃ የሚያወጡትን ይመዝግቡ፤ የጥገና እና የአገልግሎት ወጪዎች በራሳቸው ይመዘገባሉ።';

  @override
  String get expensesTotal => 'ጠቅላላ';

  @override
  String get expenseAutomatic => 'በራሱ የተመዘገበ';

  @override
  String get expenseAutomaticHelp =>
      'ከጥገና፣ ከመሣሪያ አገልግሎት ወይም ከጋራ ቆጣሪ ቢል በራሱ የተመዘገበ ነው። እዚያ ላይ ይቀይሩት።';

  @override
  String get expenseVendor => 'የተከፈለው ለ';

  @override
  String get expenseVendorOptional => 'የተከፈለው ለ (ካለ)';

  @override
  String get addReceiptPhoto => 'የደረሰኝ ፎቶ';

  @override
  String get deleteExpenseConfirm => 'ይህ ወጪ ይሰረዝ?';

  @override
  String get expenseProperty => 'ንብረት';

  @override
  String get expenseUnit => 'ክፍል';

  @override
  String get expenseWholeProperty => 'ሙሉ ንብረቱ';

  @override
  String get expenseCategory => 'ዓይነት';

  @override
  String get expenseAmount => 'መጠን (ብር)';

  @override
  String get expenseDate => 'የተከፈለበት ቀን';

  @override
  String get expenseDescription => 'ለምን';

  @override
  String get expenseDescriptionHint => 'ለምሳሌ አዲስ የውሃ ፓምፕ';

  @override
  String get expenseRepair => 'ጥገና';

  @override
  String get expenseMaintenance => 'የመሣሪያ አገልግሎት';

  @override
  String get expenseLandLease => 'የመሬት ሊዝ';

  @override
  String get expenseUtility => 'መብራት እና ውሃ';

  @override
  String get expenseTax => 'ግብር እና ክፍያዎች';

  @override
  String get expenseInsurance => 'ኢንሹራንስ';

  @override
  String get expenseSecurityCleaning => 'ጥበቃ እና ጽዳት';

  @override
  String get expenseOther => 'ሌላ';

  @override
  String get dashboardExpenses => 'በዚህ ወር የወጣ';

  @override
  String get repairCost => 'ወጪ (ብር፣ ካለ)';

  @override
  String get repairCostHelp => 'እንደ ወጪ ይመዘገባል';

  @override
  String get repairCostRecorded => 'የጥገና ወጪ፣ እንደ ወጪ ተመዝግቧል';

  @override
  String get reportExpenses => 'ወጪዎች';

  @override
  String get reportNoExpenses => 'የተመዘገበ ወጪ የለም';

  @override
  String get reportTotalReceived => 'የተቀበሉት ኪራይ';

  @override
  String get reportExpensesTotal => 'ወጪዎች';

  @override
  String get reportNet => 'የተጣራ';

  @override
  String get reportExpensesNote =>
      'ወጪዎቹ በመተግበሪያው የመዘገቧቸው ናቸው። የትኞቹ ከግብር እንደሚቀነሱ ከሂሳብ ባለሙያዎ ይጠይቁ።';

  @override
  String get moveOut => 'ቤት መልቀቅ';

  @override
  String get moveOutInProgress => 'መልቀቅ በሂደት ላይ';

  @override
  String get settleMoveOut => 'ተቀማጩን አጠናቅቀው ውሉን ያቋርጡ';

  @override
  String get settleMoveOutConfirm => 'አጠናቅቅ';

  @override
  String settleRefundLine(String amount) {
    return 'ለተከራዩ የሚመለስ፦ $amount';
  }

  @override
  String get settleNoRefund => 'የሚመለስ የለም፤ ተቀማጩ በቅናሾቹ ተሸፍኗል።';

  @override
  String moveOutBalanceOwed(String amount) {
    return 'ተከራዩ አሁንም $amount ይቀራቸዋል።';
  }

  @override
  String get settleEndsLease => 'ይህ ውሉን ያቋርጣል፣ ክፍሉን ባዶ ያደርጋል፤ መመለስ አይቻልም።';

  @override
  String get refundReference => 'የተመላሽ ማጣቀሻ (ካለ)';

  @override
  String get sendStatementToTenant => 'መግለጫውን ለተከራዩ ይላኩ';

  @override
  String get moveOutCondition => 'የቤቱ ሁኔታ ፍተሻ';

  @override
  String get movedOutOn => 'የለቀቁበት ቀን';

  @override
  String get keysReturned => 'ቁልፍ ተመልሷል';

  @override
  String get conditionNotesEmpty => 'ስለ ቤቱ ሁኔታ ማስታወሻ ያክሉ (ግድግዳ፣ ወለል፣ ቆጣሪ…)';

  @override
  String get deductions => 'ቅናሾች';

  @override
  String get addDeduction => 'አክል';

  @override
  String get noDeductions => 'ምንም ቅናሽ የለም። ሙሉ ተቀማጩ ይመለሳል።';

  @override
  String get deductionKind => 'ዓይነት';

  @override
  String get deductionDescription => 'ለምን';

  @override
  String get deductionDescriptionHint => 'ለምሳሌ የመኝታ ቤት ግድግዳ ቀለም';

  @override
  String get deductionUnpaidRent => 'ያልተከፈለ ኪራይ';

  @override
  String get deductionUnpaidUtility => 'ያልተከፈለ የአገልግሎት ድርሻ';

  @override
  String get deductionDamage => 'ጉዳት';

  @override
  String get deductionCleaning => 'ጽዳት';

  @override
  String get deductionKeys => 'ቁልፍ';

  @override
  String get deductionOther => 'ሌላ';

  @override
  String get depositHeld => 'የተያዘ ተቀማጭ';

  @override
  String get refund => 'ተመላሽ';

  @override
  String get stillOwed => 'የሚቀር እዳ';

  @override
  String get moveOutSettled => 'ተጠናቋል። ውሉ አብቅቷል።';

  @override
  String refundedBy(String method) {
    return 'በ$method ተመልሷል';
  }

  @override
  String get depositStatement => 'የተቀማጭ ሂሳብ መግለጫ';

  @override
  String get shareStatement => 'መግለጫውን ያጋሩ (PDF)';

  @override
  String get statementSent => 'መግለጫው ለተከራዩ ተልኳል።';

  @override
  String get methodDeposit => 'ከተቀማጭ';

  @override
  String get tenantPage => 'የተከራይ ገጽ';

  @override
  String get tenantPageHelp =>
      'የተከራዩ የራሱ ገጽ፦ ቀሪ ሂሳብ፣ ደረሰኞች፣ ጥገናዎች እና ማስታወቂያዎች። መተግበሪያ አያስፈልግም።';

  @override
  String get tenantPageSent => 'ሊንኩ ለተከራዩ ተልኳል።';

  @override
  String get sendToTenant => 'ላክ';

  @override
  String get share => 'አጋራ';

  @override
  String get copy => 'ቅዳ';

  @override
  String get resetLink => 'አዲስ ሊንክ';

  @override
  String get resetTenantPageConfirm => 'አዲስ ሊንክ ይሠራ? የድሮው መሥራት ያቆማል።';

  @override
  String get team => 'ቡድን';

  @override
  String get teamHelp => 'ሁለተኛ ባለቤት፣ እንዲሁም ክፍያ የሚመዘግቡና ጥገና የሚከታተሉ ጠባቂዎች';

  @override
  String get secondOwner => 'ሁለተኛ ባለቤት';

  @override
  String get caretakers => 'ጠባቂዎች';

  @override
  String get addSecondOwner => 'ሁለተኛ ባለቤት ያክሉ';

  @override
  String get secondOwnerCan =>
      'ባል፣ ሚስት ወይም የንግድ አጋር ተመሳሳይ ቤቶችን ከራሳቸው ስልክ ማስተዳደር ይችላሉ። እርስዎ የሚችሉትን ሁሉ ማድረግ ይችላሉ፤ አካውንቱን መዝጋት፣ የኦንላይን ኪራይ የባንክ ሂሳብ መቀየር፣ ባለቤት መጨመር ወይም ማስወገድ ግን አይችሉም።';

  @override
  String get secondOwnerInviteHelp =>
      'ሁሉንም ቤቶችዎን፣ ተከራዮችዎን፣ ክፍያዎችዎንና ሪፖርቶችዎን ያያሉ። ውሎችና ደረሰኞች በዋናው ባለቤት ስም ይቀጥላሉ።';

  @override
  String secondOwnerWith(String name) {
    return 'ከ$name ጋር ሁለተኛ ባለቤት';
  }

  @override
  String get secondOwnerHelp => 'ውሎችና ደረሰኞች በዋናው ባለቤት ስም ናቸው።';

  @override
  String get addCaretaker => 'ጠባቂ ያክሉ';

  @override
  String get sendInvite => 'ግብዣ ላክ';

  @override
  String get caretakerName => 'ስም';

  @override
  String get inviteHelp => 'መተግበሪያውን ጭነው በዚህ ቁጥር እንዲገቡ የሚገልጽ SMS ይደርሳቸዋል።';

  @override
  String get caretakerCan =>
      'ጠባቂዎች ክፍያ መመዝገብ፣ ጥገና መከታተል፣ የቆጣሪ ቢል ማስገባት እና ለተከራዮች መልዕክት መላክ ይችላሉ። ሪፖርት፣ ወጪና የተቀመጠ የመታወቂያ ቁጥር ማየት፣ የገንዘብ ቅንብሮችን መቀየር ወይም ውልና ንብረት መፍጠር፣ ማቋረጥ ወይም መሰረዝ አይችሉም።';

  @override
  String get teamEmpty => 'እስካሁን ጠባቂ የለም።';

  @override
  String get caretakerJoined => 'ንቁ';

  @override
  String get caretakerInvited => 'ተጋብዘዋል፣ ገና አልገቡም';

  @override
  String get removeCaretaker => 'አስወግድ';

  @override
  String removeCaretakerConfirm(String name) {
    return '$name ይወገዱ? ከመተግበሪያው ይወጣሉ፤ መልሰው እስካላከሏቸው ድረስ መግባት አይችሉም።';
  }

  @override
  String workingFor(String name) {
    return 'የ$name ጠባቂ';
  }

  @override
  String get caretakerHelp => 'አንዳንድ ተግባራት ለአከራዩ ብቻ ናቸው።';

  @override
  String loggedBy(String name) {
    return 'የመዘገበው $name';
  }

  @override
  String handledBy(String name) {
    return 'የተከታተለው $name';
  }

  @override
  String get onlyLandlordSettles => 'ተቀማጩን አጠናቅቆ ውሉን ማቋረጥ የሚችሉት አከራዩ ብቻ ናቸው።';

  @override
  String get renewLease => 'ውል ያድሱ';

  @override
  String renewLeaseHelp(int days) {
    return 'በ$days ቀናት ያበቃል። ወደ አዲስ ማብቂያ ቀን ያራዝሙት።';
  }

  @override
  String get renew => 'አድስ';

  @override
  String currentEnd(String date) {
    return 'አሁን ያለው ማብቂያ፦ $date';
  }

  @override
  String get newEndDate => 'አዲስ ማብቂያ ቀን';

  @override
  String rentFrom(String date) {
    return 'ከ$date ጀምሮ ወርሃዊ ኪራይ (ብር)';
  }

  @override
  String maxRentHint(String amount, String cap) {
    return 'እስከ $amount (የዓመት $cap% ገደብ)';
  }

  @override
  String get leaseRenewed => 'ውሉ ታድሷል';

  @override
  String leaseRenewedBody(String date, String rent) {
    return 'አሁን የሚያበቃው $date። ኪራይ፦ $rent። ተጨማሪ ስምምነቱን አትመው ከተከራዩ ጋር ፈርመው በወረዳ ያስመዝግቡ።';
  }

  @override
  String get renewalAddendum => 'የማደሻ ተጨማሪ ስምምነት';

  @override
  String get close => 'ዝጋ';

  @override
  String get leasesEnding => 'በቅርቡ የሚያበቁ ውሎች';

  @override
  String get leasesEndingEmpty => 'በሚቀጥሉት 60 ቀናት የሚያበቃ ውል የለም።';

  @override
  String get aboveYearlyLimit => 'ከዓመታዊ ገደቡ በላይ ነው።';

  @override
  String increaseTooSoon(String date) {
    return 'ኪራይ በ12 ወር ውስጥ አንድ ጊዜ ብቻ ሊጨምር ይችላል። ቀጣዩ ጭማሪ ከ$date ጀምሮ ይቻላል።';
  }

  @override
  String get reportShareExcel => 'ለሂሳብ ባለሙያ Excel ያጋሩ';

  @override
  String get reportShareExcelHelp =>
      'ሁሉም ክፍያዎችና ወጪዎች፣ የኪራይ ዝርዝር እና ማጠቃለያ በሰንጠረዥ።';

  @override
  String get pushNotifications => 'ማሳወቂያዎች';

  @override
  String get pushNotificationsHelp => 'አዲስ ጥገና፣ ክፍያ እና የውል ማስታወሻዎች በዚህ ስልክ';

  @override
  String get open => 'ክፈት';

  @override
  String get arrears => 'ያለፈበት ኪራይ';

  @override
  String get arrearsEmpty => 'ኪራይ ያላለፈበት የለም።';

  @override
  String daysOverdue(int days) {
    return '$days ቀናት አልፎታል';
  }

  @override
  String monthsBehind(int count) {
    return '$count ወር ቀሪ';
  }

  @override
  String nextStep(String step) {
    return 'ቀጣይ እርምጃ፦ $step';
  }

  @override
  String get onPaymentPlan => 'በክፍያ ዕቅድ ላይ';

  @override
  String get arrearsCleared => 'ሁሉም ተከፍሏል';

  @override
  String get arrearsReminder => 'ወዳጃዊ ማስታወሻ';

  @override
  String get arrearsNotice => 'ጠንካራ ማሳሰቢያ';

  @override
  String get arrearsDemandLetter => 'የክፍያ ጥያቄ ደብዳቤ';

  @override
  String get arrearsPlan => 'የክፍያ ዕቅድ';

  @override
  String get arrearsNote => 'ማስታወሻ';

  @override
  String get arrearsReminderHelp =>
      'መጠኑንና የተከራይ ገጻቸውን የያዘ ትሁት SMS፤ እንዲከፍሉ ወይም ደውለው ቀን እንዲወስኑ ይጠይቃል።';

  @override
  String get arrearsNoticeHelp =>
      'በ7 ቀናት ውስጥ እንዲከፍሉ ወይም የክፍያ ዕቅድ እንዲስማሙ የሚጠይቅ SMS።';

  @override
  String get arrearsDemandLetterHelp =>
      'እያንዳንዱን ያልተከፈለ ወር የሚዘረዝር የ15 ቀን ገደብ ያለው መደበኛ ደብዳቤ (PDF)፤ አትመው የሚያደርሱት።';

  @override
  String get arrearsSent => 'ለተከራዩ ተልኳል።';

  @override
  String get arrearsHistory => 'ታሪክ';

  @override
  String get arrearsNoHistory => 'እስካሁን ምንም አልተደረገም።';

  @override
  String get arrearsNoteHint => 'ለምሳሌ ደውዬ ነበር፣ ዓርብ ይከፍላሉ';

  @override
  String get send => 'ላክ';

  @override
  String get agreePlan => 'ዕቅዱን አጽድቅ';

  @override
  String planIntro(String amount) {
    return '$amount በወርሃዊ ክፍያዎች ይከፋፈል። ተከራዩ ከእያንዳንዱ ክፍያ አንድ ቀን በፊት ማስታወሻ ይደርሳቸዋል።';
  }

  @override
  String get instalments => 'የክፍያዎች ብዛት';

  @override
  String get firstInstalment => 'የመጀመሪያ ክፍያ';

  @override
  String planProgress(String paid, String total) {
    return 'ዕቅድ፦ ከ$total $paid ተከፍሏል';
  }

  @override
  String get cancelPlan => 'ዕቅዱን ሰርዝ';

  @override
  String get cancelPlanConfirm => 'ይህ የክፍያ ዕቅድ ይሰረዝ?';

  @override
  String get no => 'አይ';

  @override
  String get leaseAgreement => 'የኪራይ ውል';

  @override
  String registrationNo(String number) {
    return 'ቁ. $number';
  }

  @override
  String agreementBlanks(String fields) {
    return 'በእጅ የሚሞሉ ባዶ ቦታዎች፦ $fields';
  }

  @override
  String get missingTenantIdNumber => 'የተከራይ መታወቂያ ቁጥር';

  @override
  String get missingPropertyLocation => 'የንብረቱ አድራሻ';

  @override
  String get agreementPdf => 'የውል PDF';

  @override
  String get extraTerms => 'ተጨማሪ ቃሎች';

  @override
  String get editRegistration => 'ምዝገባውን አስተካክል';

  @override
  String get recordRegistration => 'ምዝገባ ይመዝግቡ';

  @override
  String get signedCopy => 'የተፈረመ ቅጂ';

  @override
  String get agreementLanguage => 'የውሉ ቋንቋ';

  @override
  String get agreementLanguageHelp =>
      'ሁለቱም ሲመረጥ እንግሊዝኛው ከእያንዳንዱ የአማርኛ አንቀጽ በታች ይሆናል።';

  @override
  String get bothLanguages => 'አማርኛ እና እንግሊዝኛ';

  @override
  String get extraTermsHelp => 'በውሉ ውስጥ እንደ ራሱ አንቀጽ ይጨመራል፤ ለምሳሌ የቤት ደንቦች።';

  @override
  String get extraTermsHint =>
      'ለምሳሌ የቤት እንስሳ አይፈቀድም። ከምሽቱ 4 ሰዓት በኋላ ጸጥታ። ቆሻሻ ማክሰኞ ይወጣል።';

  @override
  String get registrationDate => 'የተመዘገበበት ቀን';

  @override
  String get registrationNumber => 'የምዝገባ ቁጥር (ካለ)';

  @override
  String get registrationOffice => 'ጽ/ቤት (ካለ)';

  @override
  String get registrationOfficeHint => 'ለምሳሌ ቦሌ ወረዳ 03';

  @override
  String get clearRegistration => 'ምዝገባውን አስወግድ';

  @override
  String get leasesToRegister => 'የሚመዘገቡ ውሎች';

  @override
  String get leasesToRegisterEmpty => 'ሁሉም ንቁ ውሎች ተመዝግበዋል።';

  @override
  String startedOn(String date) {
    return 'የጀመረው $date';
  }

  @override
  String unregisteredBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ውሎች ገና አልተመዘገቡም',
      one: '1 ውል ገና አልተመዘገበም',
      zero: '0 ውሎች ገና አልተመዘገቡም',
    );
    return '$_temp0';
  }

  @override
  String get unregisteredBannerHelp => 'ውሉን አትመው ይፈርሙ እና በወረዳ ያስመዝግቡ።';

  @override
  String registeredDate(String date) {
    return '$date ተመዝግቧል';
  }

  @override
  String get pasteSms => 'የክፍያ SMS ይለጥፉ';

  @override
  String get pasteSmsHelp =>
      'የቴሌብር ወይም የባንክ ማረጋገጫ መልዕክቱን ቀድተው እዚህ ይለጥፉ። መጠኑ፣ ማጣቀሻው እና ቀኑ እንዲያረጋግጡ ይሞላሉ።';

  @override
  String get pasteSmsHint => 'SMS-ውን እዚህ ይለጥፉ';

  @override
  String get pasteFromClipboard => 'ለጥፍ';

  @override
  String get smsNoAmount => 'በዚህ መልዕክት ውስጥ መጠን አልተገኘም። ሙሉውን SMS መቅዳትዎን ያረጋግጡ።';

  @override
  String get smsFrom => 'ከ';

  @override
  String get useSms => 'እነዚህን ዝርዝሮች ተጠቀም';

  @override
  String get smsFilled => 'ከSMS-ው ተሞልቷል። ከማስቀመጥዎ በፊት ዝርዝሮቹን ያረጋግጡ።';

  @override
  String smsOtherPayer(String payer, String tenant) {
    return 'ይህ መልዕክት ከ$tenant ሳይሆን ከ$payer የመጣ ይመስላል። ከማስቀመጥዎ በፊት ያረጋግጡ።';
  }

  @override
  String get smsPickLease => 'ይህ ክፍያ ከየትኛው ተከራይ ነው?';

  @override
  String get smsLikely => 'ሊሆን ይችላል';

  @override
  String get smsNoLeases => 'ንቁ ውል የለም።';

  @override
  String get statement => 'የሂሳብ መግለጫ';

  @override
  String get wholeLease => 'ሙሉ ውሉ';

  @override
  String get thisYear => 'ይህ ዓመት';

  @override
  String get last3Months => 'ያለፉት 3 ወራት';

  @override
  String get customRange => 'ቀን ይምረጡ';

  @override
  String get openingBalance => 'ከቀድሞ የዞረ';

  @override
  String get totalCharged => 'የተጠየቀ';

  @override
  String get totalPaid => 'የተከፈለ';

  @override
  String get closingBalance => 'ሂሳብ';

  @override
  String balanceOwed(String amount) {
    return '$amount ዕዳ';
  }

  @override
  String balanceAhead(String amount) {
    return '$amount በቅድሚያ የተከፈለ';
  }

  @override
  String get statementEmpty => 'በዚህ ጊዜ የተጠየቀም የተከፈለም የለም።';

  @override
  String get shareStatementPdf => 'መግለጫውን ያጋሩ (PDF)';

  @override
  String get getStarted => 'እንጀምር';

  @override
  String get getStartedHelp => 'በመተግበሪያው ኪራይ መሰብሰብ ለመጀመር ጥቂት እርምጃዎች።';

  @override
  String stepsDone(int done, int total) {
    return 'ከ$total $done ተጠናቀዋል';
  }

  @override
  String get setupComplete => 'ሁሉም ተዘጋጅቷል። በጣም ጥሩ!';

  @override
  String get hide => 'ደብቅ';

  @override
  String get optional => 'አማራጭ';

  @override
  String get setupProfileTitle => 'ስምዎን ያስገቡ';

  @override
  String get setupProfileHelp => 'በደረሰኞች፣ በውሎች እና ለተከራዮች በሚላኩ መልዕክቶች ላይ ይወጣል።';

  @override
  String get yourFullName => 'ሙሉ ስምዎ';

  @override
  String get yourFullNameHelp => 'ተከራዮች እንደሚያውቁዎት፣ ለምሳሌ አቤል ከበደ';

  @override
  String get setupPropertyTitle => 'ንብረትዎን ያክሉ';

  @override
  String get setupPropertyHelp => 'ግቢው ወይም ሕንፃው፣ ከክፍለ ከተማውና ወረዳው ጋር።';

  @override
  String get setupUnitsTitle => 'ክፍሎቹን ወይም አፓርታማዎቹን ያክሉ';

  @override
  String get setupUnitsHelp => 'ንብረቱን ከፍተው የሚያከራዩትን እያንዳንዱን ክፍል ያክሉ።';

  @override
  String get setupTenantTitle => 'ተከራይ ያክሉ';

  @override
  String get setupTenantHelp => 'ስምና ስልክ ቁጥር፤ ደረሰኝ በSMS ወይም በቴሌግራም ይደርሳቸዋል።';

  @override
  String get setupLeaseTitle => 'ውል ያክሉ';

  @override
  String get setupLeaseHelp =>
      'ንብረቱን ከፍተው ባዶ ክፍል ላይ በመንካት ውሉን ያክሉ። ከዚያ ኪራይ በየወሩ ይጠየቃል።';

  @override
  String get setupPaymentTitle => 'ክፍያ ይመዝግቡ';

  @override
  String get setupPaymentHelp =>
      'ከክፍያዎች ገጽ፣ ወይም የቴሌብር ወይም የባንክ SMS በመለጠፍ። ተከራዩ ደረሰኝ ያገኛሉ።';

  @override
  String get setupTenantPageTitle => 'ለተከራይ ገጻቸውን ይላኩ';

  @override
  String get setupTenantPageHelp =>
      'ውል ከፍተው የተከራይ ገጹን ይላኩ፦ ቀሪ ሂሳብ፣ ደረሰኞችና ጥገና፣ መተግበሪያ ሳያስፈልግ።';

  @override
  String get setupTelegramTitle => 'ቴሌግራም ያገናኙ';

  @override
  String get setupTelegramHelp => 'የጥገናና የክፍያ ማሳወቂያዎችን በቴሌግራም በነጻ ያግኙ።';

  @override
  String get setupCaretakerTitle => 'ጠባቂ ይጋብዙ';

  @override
  String get setupCaretakerHelp => 'ክፍያ የሚመዘግብና ጥገና የሚከታተል በቦታው ያለ ሰው።';

  @override
  String get documentDetails => 'ለሰነዶች የሚያስፈልጉ ዝርዝሮች';

  @override
  String get documentDetailsHelp =>
      'ስምዎ፣ የመታወቂያ ቁጥርዎና አድራሻዎ፤ በውሎችና በደብዳቤዎች ላይ ይታተማሉ።';

  @override
  String get documentDetailsMissing =>
      'ውሎች ባዶ ቦታ እንዳይኖራቸው የመታወቂያ ቁጥርዎንና አድራሻዎን ያስገቡ።';

  @override
  String get idNumberLabel => 'የመታወቂያ ቁጥር (የቀበሌ መታወቂያ ወይም ፋይዳ)';

  @override
  String get idNumberPrivate => 'ተመስጥሮ ይቀመጣል፤ በሰነዶችዎ ላይ ብቻ ይታተማል።';

  @override
  String get addressLabel => 'አድራሻዎ';

  @override
  String get addressHint => 'ለምሳሌ ቦሌ፣ ወረዳ 03፣ የቤት ቁጥር 55';

  @override
  String get missingLandlordIdNumber => 'የእርስዎ መታወቂያ ቁጥር (ቅንብሮች)';

  @override
  String get prepaidRent => 'አስቀድሞ የተከፈለ ኪራይ (ከመልቀቂያ በኋላ)';

  @override
  String get reportRefunded => 'የተመለሰ ኪራይ';

  @override
  String get messages => 'መልዕክቶች';

  @override
  String get rentReminders => 'የኪራይ ማስታወሻዎች';

  @override
  String get rentRemindersHelp =>
      'ከሚከፈልበት ቀን በፊትና በዕለቱ የሚላኩ ማስታወሻዎች። ደረሰኞችና ማሳሰቢያዎች ሁልጊዜ ይላካሉ።';

  @override
  String get quietHoursNote =>
      'ከምሽቱ 3 ሰዓት እስከ ጠዋቱ 1 ሰዓት ምንም አይላክም፤ እነዚያ መልዕክቶች ጠዋት 1 ሰዓት ይላካሉ።';

  @override
  String get noMessages => 'እስካሁን የተላከ መልዕክት የለም።';

  @override
  String get messageSent => 'ተልኳል';

  @override
  String get messageFailed => 'አልተላከም';

  @override
  String get messageQueued => 'በመላክ ላይ';

  @override
  String messageScheduled(String time) {
    return 'በ$time';
  }

  @override
  String get remindersOff => 'ማስታወሻ ጠፍቷል';

  @override
  String get annualSummary => 'የዓመት ማጠቃለያ';

  @override
  String get averageOccupancy => 'አማካይ የተከራዩ ክፍሎች';

  @override
  String occupancyShort(int percent) {
    return '$percent% ተከራይቷል';
  }

  @override
  String get wholeYear => 'ዓመት';

  @override
  String get downloadMyData => 'መረጃዬን አውርድ';

  @override
  String get downloadMyDataHelp => 'በመተግበሪያው ያለውን ሁሉ እንደ ሰንጠረዥ ፋይሎች (ZIP)።';

  @override
  String get preparingData => 'መረጃዎ እየተዘጋጀ ነው…';

  @override
  String get deleteAccount => 'አካውንቱን ሰርዝ';

  @override
  String get deleteAccountHelp => 'አካውንትዎንና መረጃዎን በሙሉ ከ30 ቀናት በኋላ ያጠፋል።';

  @override
  String get deleteAccountWarning =>
      'ንብረቶችዎ፣ ተከራዮችዎ፣ ውሎችዎ፣ ክፍያዎችዎ፣ ፎቶዎችዎ፣ ጠባቂዎችዎና ሁለተኛው ባለቤት ከዛሬ ጀምሮ በ30 ቀናት ውስጥ ይሰረዛሉ። እስከዚያ ሐሳብዎን መቀየር ይችላሉ። ቅጂ ከፈለጉ መጀመሪያ መረጃዎን ያውርዱ።';

  @override
  String get deleteAccountConfirm => 'በ30 ቀናት ውስጥ ሰርዝ';

  @override
  String get typeYourPhone => 'ለማረጋገጥ ስልክ ቁጥርዎን ያስገቡ';

  @override
  String deletionScheduled(String date) {
    return 'አካውንትዎ $date ይሰረዛል።';
  }

  @override
  String get keepAccount => 'አካውንቱን አቆይ';

  @override
  String get savedOfflineItemHelp =>
      'ግንኙነት የለም። ኢንተርኔት ሲመለስ ከፎቶዎቹ ጋር በራሱ ይላካል።';

  @override
  String get waitingToSync => 'ለመላክ በመጠባበቅ ላይ';

  @override
  String get waitingToSyncHelp =>
      'እነዚህ ያለ ግንኙነት በዚህ ስልክ ላይ ተቀምጠዋል። ኢንተርኔት ሲመለስ በራሳቸው ይላካሉ።';

  @override
  String get syncPayments => 'ክፍያዎች';

  @override
  String get syncExpenses => 'ወጪዎች';

  @override
  String get syncRepairs => 'ጥገናዎች';

  @override
  String get allSynced => 'ሁሉም ተልኳል';

  @override
  String syncedSome(int sent, int left) {
    return '$sent ተልኳል። $left ገና ይጠብቃሉ።';
  }

  @override
  String photosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ፎቶዎች',
      one: '1 ፎቶ',
      zero: '0 ፎቶዎች',
    );
    return '$_temp0';
  }

  @override
  String get discardItemConfirm => 'ያልተላከውን ይህን መረጃ ይሰርዙ? ፎቶዎቹም ይሰረዛሉ።';

  @override
  String rentNoticeHint(int days, String date) {
    return 'ጭማሪ የ$days ቀን የጽሑፍ ማስታወቂያ ያስፈልገዋል፤ ቀደም ብሎ የሚጀምርበት ቀን $date።';
  }

  @override
  String get tenantAgreedInWriting => 'ተከራዩ በጽሑፍ ተስማምተዋል';

  @override
  String get tenantAgreedHelp => 'ቀደም ብሎ ለመጀመር ያስችላል። የተፈረመውን ስምምነት ያስቀምጡ።';

  @override
  String get textTenantAboutRent => 'ለተከራዩ መልዕክት ላክ';

  @override
  String get textTenantAboutRentHelp =>
      'አዲሱን ኪራይና የሚጀምርበትን ቀን አሁን፣ ማስታወሻውን ደግሞ ከአንድ ሳምንት በፊት ይልካል።';

  @override
  String get rentChangeUpcoming => 'የሚመጣ';

  @override
  String rentNoticeGiven(int days) {
    return 'የ$days ቀን ማስታወቂያ';
  }

  @override
  String get tenantTexted => 'ለተከራዩ ተልኳል';

  @override
  String get rentNoticeLetter => 'የማስታወቂያ ደብዳቤ';

  @override
  String get rentNoticeLetterHelp => 'ያትሙት፣ ተከራዩ እንዲፈርሙ ያድርጉ፣ ቅጂውንም ያስቀምጡ።';

  @override
  String get cancelRentChange => 'ለውጡን ሰርዝ';

  @override
  String get cancelRentChangeConfirm => 'ይህን የኪራይ ለውጥ ይሰርዙ? ኪራዩ እንዳለ ይቀጥላል።';

  @override
  String get cancelRentChangeNotified =>
      'ይህን የኪራይ ለውጥ ይሰርዙ? ተከራዩ ስለተነገራቸው መሰረዙን የሚገልጽ መልዕክት ይደርሳቸዋል።';

  @override
  String get keepIt => 'ይቆይ';

  @override
  String get rentChangeCancelled => 'የኪራይ ለውጡ ተሰርዟል';

  @override
  String get unitHistory => 'የቤቱ ታሪክ';

  @override
  String get unitTimeline => 'የጊዜ ሰሌዳ';

  @override
  String unitThisYear(int year) {
    return 'በዚህ ዓመት ($year)';
  }

  @override
  String get occupancy => 'የተያዘበት መጠን';

  @override
  String get daysEmpty => 'ባዶ የነበረባቸው ቀናት';

  @override
  String get rentLostToVacancy => 'ባዶ ሆኖ የቀረ ኪራይ';

  @override
  String get repairCosts => 'የጥገና ወጪ';

  @override
  String get currentRentLabel => 'የአሁኑ ኪራይ';

  @override
  String get tenantsSoFar => 'እስካሁን የነበሩ ተከራዮች';

  @override
  String get averageStay => 'አማካይ የቆይታ ጊዜ';

  @override
  String monthsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ወራት',
      one: '1 ወር',
      zero: '0 ወራት',
    );
    return '$_temp0';
  }

  @override
  String get repairCostsAllTime => 'የጥገና ወጪ (በአጠቃላይ)';

  @override
  String trackedSince(String date) {
    return 'ቤቱ ከተጨመረበት ከ$date ጀምሮ የተቆጠረ።';
  }

  @override
  String get vacancyUnpricedHelp =>
      'ከባዶ ጊዜው ከፊሉ የሚሰላበት ኪራይ የለውም፤ ቤቱ ተከራይቶ ወይም ማስታወቂያ ወጥቶለት አያውቅም።';

  @override
  String get vacancyUnpriced => 'የሚሰላበት ኪራይ የለም';

  @override
  String eventLeaseStarted(String tenant) {
    return '$tenant ገቡ';
  }

  @override
  String eventRent(String amount) {
    return 'ኪራይ $amount';
  }

  @override
  String eventLeaseEnded(String tenant) {
    return '$tenant ለቀቁ';
  }

  @override
  String get eventEndedEarly => 'ቀደም ብሎ አብቅቷል';

  @override
  String eventRentChanged(String from, String to) {
    return 'ኪራይ $from → $to';
  }

  @override
  String eventEmptySince(int days) {
    return 'እስካሁን ለ$days ቀናት ባዶ';
  }

  @override
  String eventEmptyFor(int days) {
    return 'ለ$days ቀናት ባዶ';
  }

  @override
  String eventUntil(String date) {
    return 'እስከ $date';
  }

  @override
  String eventLost(String amount) {
    return '$amount ቀርቷል';
  }

  @override
  String get vacancyTitle => 'ባዶ ቤቶች';

  @override
  String daysEmptyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ቀናት ባዶ',
      one: '1 ቀን ባዶ',
      zero: '0 ቀናት ባዶ',
    );
    return '$_temp0';
  }

  @override
  String occupancyValue(String percent) {
    return '$percent% ተይዟል';
  }

  @override
  String get vacancyHowCounted =>
      'የቀረ ኪራይ = ባዶ ቀናት × የወር ኪራይ ÷ 30፤ የቀጣዩን ተከራይ፣ የቀደመውን ተከራይ ወይም የማስታወቂያውን ኪራይ በመጠቀም።';

  @override
  String vacancyUnpricedUnits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ቤቶች ተከራይተው ወይም ማስታወቂያ ወጥቶላቸው ስለማያውቁ አልተሰሉም።',
      one: '1 ቤት ተከራይቶ ወይም ማስታወቂያ ወጥቶለት ስለማያውቅ አልተሰላም።',
      zero: '0 ቤቶች ተከራይተው ወይም ማስታወቂያ ወጥቶላቸው ስለማያውቁ አልተሰሉም።',
    );
    return '$_temp0';
  }

  @override
  String emptySinceDate(String date) {
    return 'ከ$date ጀምሮ ባዶ';
  }

  @override
  String get dashboardVacancyLost => 'በዚህ ዓመት በባዶ ቤቶች የቀረ ኪራይ';

  @override
  String get paymentRecord => 'የክፍያ መዝገብ';

  @override
  String get ratingGood => 'በሰዓቱ ከፋይ';

  @override
  String get ratingFair => 'አንዳንዴ የሚያዘገይ';

  @override
  String get ratingPoor => 'ብዙ ጊዜ የሚያዘገይ';

  @override
  String get ratingNew => 'ለመገምገም ገና ነው';

  @override
  String get ratingNewHelp => 'የ3 ወር ኪራይ ሲደርስ ግምገማ ይታያል።';

  @override
  String onTimePercent(String percent) {
    return '$percent% በሰዓቱ';
  }

  @override
  String averageDaysLate(int days) {
    return 'የዘገዩ ክፍያዎች በአማካይ $days ቀን ዘግይተዋል';
  }

  @override
  String get paidOnTime => 'በሰዓቱ';

  @override
  String get paidLate => 'የዘገየ';

  @override
  String get notPaid => 'ያልተከፈለ';

  @override
  String lastMonths(int count) {
    return 'ያለፉት $count ወራት';
  }

  @override
  String daysLateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ቀናት ዘግይቷል',
      one: '1 ቀን ዘግይቷል',
      zero: '0 ቀናት ዘግይቷል',
    );
    return '$_temp0';
  }

  @override
  String owesNow(String amount) {
    return 'አሁን $amount እዳ አለበት';
  }

  @override
  String tenantSince(String date) {
    return 'ከ$date ጀምሮ ተከራይ';
  }

  @override
  String leasesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ውሎች',
      one: '1 ውል',
      zero: '0 ውሎች',
    );
    return '$_temp0';
  }

  @override
  String paymentRecordHowCounted(int days) {
    return 'የደረሱ የኪራይ ወራትን ይቆጥራል። በሰዓቱ ማለት ከመክፈያው ቀን በኋላ እስከ $days ቀን ድረስ ሙሉ በሙሉ የተከፈለ ማለት ነው።';
  }

  @override
  String get privateNotes => 'የግል ማስታወሻ';

  @override
  String get privateNotesHelp => 'እርስዎ ብቻ ያያሉ። የሚታወስ ነገር ይጻፉ።';

  @override
  String get privateNotesShared =>
      'እርስዎ ብቻ ያያሉ፤ ነገር ግን ተከራዩ መረጃቸውን ከጠየቁ ይሰጣቸዋል። እውነታን ብቻ ይጻፉ።';

  @override
  String get rentedBefore => 'ከዚህ በፊት ተከራይቷል';

  @override
  String get remindAllWhoOwe => 'ዕዳ ያለባቸውን ሁሉ አስታውስ';

  @override
  String remindWhoOwes(String month) {
    return 'የ$month ዕዳ ያለባቸውን አስታውስ';
  }

  @override
  String get nobodyOwes => 'በዚህ ወር የኪራይ ዕዳ ያለበት የለም።';

  @override
  String owedByCount(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ተከራዮች',
      one: '1 ተከራይ',
      zero: '0 ተከራዮች',
    );
    return '$_temp0 $amount ዕዳ አለባቸው';
  }

  @override
  String get sampleMessage => 'የሚደርሳቸው መልዕክት';

  @override
  String get skipOptedOut => 'ማስታወሻ አጥፍተዋል';

  @override
  String get skipRemindedToday => 'ዛሬ ተልኮላቸዋል';

  @override
  String get skipNoTenant => 'ተከራይ የለም';

  @override
  String get remindersQuietHours =>
      'ከምሽቱ 3 ሰዓት እስከ ጠዋቱ 1 ሰዓት የተላኩ መልዕክቶች ጠዋት 1 ሰዓት ላይ ይደርሳሉ።';

  @override
  String sendRemindersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ማስታወሻዎች ላክ',
      one: '1 ማስታወሻ ላክ',
      zero: 'ማንም አልተመረጠም',
    );
    return '$_temp0';
  }

  @override
  String sendRemindersConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'አሁን ለ$count ተከራዮች ይላክ?',
      one: 'አሁን ለ1 ተከራይ ይላክ?',
      zero: 'አሁን ለ0 ተከራዮች ይላክ?',
    );
    return '$_temp0';
  }

  @override
  String remindersSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ማስታወሻዎች ተልከዋል',
      one: '1 ማስታወሻ ተልኳል',
      zero: 'ምንም ማስታወሻ አልተላከም',
    );
    return '$_temp0';
  }

  @override
  String get paidThrough => 'ኪራይ የተከፈለው እስከ';

  @override
  String get paidThroughHelp =>
      'እስከዚህ ወር ያለው ኪራይ እንደ ዕዳ አይቆጠርም። ከዚህ ወር በላይ በቅድሚያ ከከፈሉ ውሉን ከፈጠሩ በኋላ እንደ ክፍያ ይመዝግቡት።';

  @override
  String get paidThroughNone => 'እስካሁን ምንም አልተከፈለም';

  @override
  String setupDoFirst(int step) {
    return 'መጀመሪያ እርምጃ $stepን ያጠናቅቁ።';
  }

  @override
  String showAll(int count) {
    return 'ሁሉንም አሳይ ($count)';
  }

  @override
  String get logoutConfirm => 'ከዚህ ስልክ ይውጡ? ተመልሰው ለመግባት የኤስኤምኤስ ኮድ ያስፈልግዎታል።';

  @override
  String logoutUnsent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count መረጃዎች ገና አልተላኩም',
      one: '1 መረጃ ገና አልተላከም',
      zero: '0 መረጃዎች አልተላኩም',
    );
    return '$_temp0። ከወጡ ሙሉ በሙሉ ይጠፋሉ። መጀመሪያ ኢንተርኔት አገናኝተው ይላኩ።';
  }

  @override
  String get logoutAnyway => 'አጥፍተው ይውጡ';

  @override
  String get editMeter => 'ቆጣሪውን አስተካክል';

  @override
  String get deleteMeter => 'ቆጣሪውን ሰርዝ';

  @override
  String deleteMeterConfirm(String name) {
    return '$name ይሰረዝ? ሂሳብ ያለው ቆጣሪ ሂሳቦቹ ሳይወገዱ ሊሰረዝ አይችልም።';
  }

  @override
  String get removeBill => 'ሂሳቡን አስወግድ';

  @override
  String removeBillConfirm(String amount) {
    return 'ይህ የ$amount ሂሳብ ይወገድ? የእያንዳንዱ ተከራይ ድርሻ ከዕዳው ላይ ይነሳል። ኤስኤምኤስ የደረሳቸው ተከራዮች አዲስ መልዕክት ስለማይደርሳቸው እርስዎ ይንገሯቸው።';
  }

  @override
  String get removeDraft => 'ረቂቅ ውሉን አስወግድ';

  @override
  String get removeDraftConfirm =>
      'ይህ ረቂቅ ውል ይወገድ? ተከራዩ ሐሳቡን ከቀየረ ይጠቀሙበት። ከዚያ ቤቱን ማከራየት ወይም እንደገና ማስተዋወቅ ይችላሉ።';

  @override
  String get editListing => 'ማስታወቂያውን አስተካክል';

  @override
  String get closeListingConfirm =>
      'ይህ ማስታወቂያ ይዘጋ? ሊንኩ ያላቸው ሰዎች ከእንግዲህ ማመልከት አይችሉም። እንደገና ለማስተዋወቅ አዲስ ማስታወቂያ ይፈጥራሉ።';

  @override
  String get saveAndAddAnother => 'አስቀምጥና ሌላ ጨምር';

  @override
  String unitAdded(String unit) {
    return '$unit ተጨምሯል።';
  }

  @override
  String get doneAdding => 'ጨርሻለሁ';

  @override
  String get leasePastEnd => 'ጊዜው አብቅቷል';

  @override
  String get leasePastEndHelp =>
      'የውሉ ጊዜ ስላበቃ አዲስ ኪራይ አይጠየቅም። ውሉን ያድሱ፣ ወይም ተከራዩ ከለቀቁ መልቀቃቸውን ይመዝግቡ።';

  @override
  String get endDatePassed =>
      'ይህ ቀን አልፏል፤ ከዚያ በኋላ ኪራይ አይጠየቅም። ተከራዩ አሁንም ካሉ የሚመጣ ቀን ይምረጡ።';

  @override
  String endDateExtended(int years) {
    return 'የመጀመሪያው $years ዓመት ስላለፈ ይህ አሁን እየሄደ ያለው የውል ጊዜ ማብቂያ ነው። በውልዎ ላይ ሌላ ቀን ካለ ይቀይሩት።';
  }

  @override
  String ofAmount(String amount) {
    return 'ከ$amount';
  }

  @override
  String get stillOwing => 'ገና ያልከፈሉ';

  @override
  String get yourBuildings => 'ንብረቶችዎ';

  @override
  String get remind => 'አስታውስ';

  @override
  String remindTenant(String name) {
    return '$nameን አስታውስ';
  }

  @override
  String get keepAnEyeOn => 'የሚከታተሉት';

  @override
  String paidOfUnits(int paid, int total) {
    return 'ከ$total $paid ከፍለዋል';
  }

  @override
  String get unitOwing => 'ዕዳ አለ';

  @override
  String get viewLease => 'ውሉን ይመልከቱ';

  @override
  String get whoPaid => 'ማን ከፈለ?';

  @override
  String get findTenant => 'ተከራይ ይፈልጉ';

  @override
  String get findTenantOrUnit => 'ተከራይ ወይም ቤት ይፈልጉ';

  @override
  String get noActiveLeases => 'እስካሁን የሚሰራ ውል የለም። መጀመሪያ ባዶ ቤት ላይ ውል ይጨምሩ።';

  @override
  String get noMatches => 'ከፍለጋው ጋር የሚዛመድ የለም።';

  @override
  String get welcomeHeadline => 'ማን እንደከፈለ በየቤቱ ይወቁ';

  @override
  String saveAmount(String amount) {
    return '$amount መዝግብ';
  }

  @override
  String get payer => 'የከፈለው';

  @override
  String get daysLeft => 'የቀሩት ቀናት';

  @override
  String get rentShort => 'ኪራይ';

  @override
  String get depositShort => 'ማስያዣ';

  @override
  String receivedFrom(String name) {
    return 'ከ$name የተቀበሉት';
  }

  @override
  String get reportKept => 'የቀረ';

  @override
  String get reportCosts => 'ወጪ';

  @override
  String get receiptFor => 'የሚሸፍነው';

  @override
  String get receiptHome => 'ቤት';

  @override
  String get receiptNo => 'የደረሰኝ ቁጥር';

  @override
  String get callTenant => 'ለተከራዩ ይደውሉ';
}
