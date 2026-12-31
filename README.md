# Kiray — Landlord App (Flutter)

Android and iOS app for small Addis Ababa landlords (2 to 20 units) to keep track of
properties, units, tenants, leases, rent and repairs. It talks only to the Laravel API in
[`Landlord-Rent-Maintenance-`](https://github.com/ads-tres/Landlord-Rent-Maintenance-).

> "Kiray" (ኪራይ, "rent") is a working name. It is set in `lib/l10n/app_*.arb` (`appName`).

## What's built so far

- Phone login with an SMS code (`/auth/otp` → `/auth/verify`). The token is kept in secure storage.
- Home, Units, Payments, Repairs and Reports tabs (caretakers don't get Reports). Tenants open
  from the search box on Home, Settings from the gear icon next to it.
- Units: one tab per property, and every unit as a door that shows whether this month's rent is paid. Add
  properties and units here. Tap a door for its tenant and lease.
- Tenants list with search, and an add-tenant form with the required privacy-notice confirmation.
- Amharic (default) and English, switchable on the login screen and in Settings.
  Noto Sans Ethiopic is bundled for Ge'ez script.
- Leases: tap a vacant unit to create one. The form follows the Addis directive: the end date defaults to
  the 2-year minimum, the due day defaults to the start day, and property condition is required.
  Unchecked items the directive asks for are flagged.
- Lease detail: balance, rent schedule, rent-change history, **change rent** (warns above the yearly cap from
  `GET /rules`), and **end lease**.
- Payments tab: one month at a time, with totals for due, collected and outstanding, filters (unpaid, late,
  partly paid, paid), and days late.
- Payments: record cash, Telebirr or bank payments from the Payments tab (tap an unpaid month) or a lease.
  Quick amounts for the balance or 1–6 months, a reference required for Telebirr and bank, and an
  optional SMS receipt. Afterwards you get the receipt number, the months covered and a **share receipt
  link** button. Payment history sits on the lease, where a mistaken entry can be removed.
- Home dashboard: collected this month, outstanding, late tenants, open repairs, leases ending soon and
  vacant units, with shortcuts to the filtered Payments tab.
- Repairs: tenants report through their repair link (shown on the lease, sent by SMS or shared). You can
  also record repairs yourself with up to 4 photos (camera or gallery, shrunk on the phone to save data).
  Move a repair from new to in progress to done, with an optional note texted to the tenant. Photos are
  private and load with your login.
- Settings: turn SMS rent reminders on or off, and **Connect Telegram** (when the server has a bot) to get an
  alert for each new tenant repair.
- **Telegram:** tenants who linked the bot get receipts, reminders and repair updates there instead of SMS, and
  are marked with a Telegram icon in the Tenants list. Repairs reported in the bot can include voice notes,
  which play from the repair page.
- **Ethiopian calendar** (default; switch in Settings): dates show as e.g. "6 ኅዳር 2019", and rent months
  as the Ethiopian months they span ("ጥቅምት–ኅዳር 2019"). Conversion is in
  `lib/core/utils/ethiopian_date.dart`, checked against the backend's andegna/calender results.
- **Quarterly income report** (Home): Ethiopian fiscal or Gregorian quarters, totals by month, property
  and method, and **Share PDF** for an accountant or the tax office. There's no tax calculation.
- **Works with weak signal:**
  - The main lists are saved on the phone and shown with a "No connection" banner when offline.
  - Payments logged offline are kept on the phone, marked **Not synced**, and sent automatically on start,
    when the app reopens, on pull-to-refresh or from **Sync now**. A `client_ref` makes sure a resend never
    creates a duplicate.
  - Saved data and unsent payments are cleared on logout.
- **Privacy:** from the Tenants list menu, **Export data** shares the tenant's records as JSON, and
  **Remove personal data** anonymizes a past tenant (payment amounts stay).
- **Compound tools** (property page ⋮ menu):
  - **Shared meters:** set up a water or electricity meter for some units (equal shares, fixed percentages or
    sub-meter readings). Enter each bill with an optional photo, preview the split, then save; each tenant's
    share becomes a charge next to their rent (marked "Electricity" or "Water"), and tenants are told.
  - **Equipment:** generator, water tank and pump with a service interval. Tap one to log a service. Home shows
    **Services due** for the coming week.
  - **Announcements:** one message to all current tenants, with the number of tenants, how many go free on
    Telegram, how many SMS and roughly what they cost before sending.
- **Vacancy listings:** tap a vacant unit → **List this unit** (asking rent, date, description, photos).
  - The listing page warns when the asking rent is above the last rent plus the yearly cap.
  - **Publish** for 30 days, then **Share listing** posts ready text in Amharic and English (Telegram,
    Facebook, a broker).
  - Applicants confirm their phone before they appear. Call, shortlist, reject or **Approve** them.
  - Approving creates the tenant and a draft lease. **Activate lease** (with the property condition) starts
    rent. All listings are under Properties → Listings.
- **Online rent (Chapa)** (Settings, when the server has Chapa): add the payout bank account (bank list from
  Chapa) and switch on. Leases then show a **Tenant pay link** to send or share; tenants pay with Telebirr,
  CBE Birr or bank, and the payment appears on the lease marked **Online** once Chapa confirms it. Our fee and
  Chapa's are taken before the money reaches the landlord's bank.
- Money is handled in santim (integers) and shown as `Br 12,500`.
- Settings shows the app version and, when configured, a **Send feedback** link to the pilot group.
- Next: pilot with 10 landlords, including a test pass on low-end Android phones.

## Structure

```
lib/
  app.dart, main.dart
  core/          config, Dio API client + errors, secure storage, router, theme, locale
  features/
    auth/        data (repository) · domain (AppUser) · application (AuthController) · presentation
    properties/  data · domain (Property, Unit) · presentation
    tenants/     data · domain (Tenant) · presentation
    leases/      data · domain (Lease, Charge, RentRules) · presentation (add, detail)
    rent/        monthly rent list
    payments/    data · domain (Payment, DashboardSummary) · presentation (log payment, receipt sheet)
    repairs/     data · domain (Repair, UnitOption) · presentation (list, detail, add)
    compound/    shared meters and bills, equipment, announcements
    listings/    vacancy listings, applications
    online_rent/ Chapa payout account and online rent switch
    reports/     quarterly income report + PDF sharing
  core/offline/  response cache (saved screens) and offline banner state
  features/payments/application/  pending (offline) payments queue
    home/        bottom-nav shell, dashboard, settings
  l10n/          app_en.arb, app_am.arb (+ generated AppLocalizations)
```

State is handled with Riverpod, HTTP with Dio, and navigation with go_router (redirects follow the auth
state). Every user-facing string lives in the ARB files.

## Running

```bash
flutter pub get
# Android emulator talking to `php artisan serve` on the host:
flutter run
# Any other API:
flutter run --dart-define=API_BASE_URL=https://api.example.et/api/v1
```

With the backend's `SMS_DRIVER=log`, the login code appears in the backend's `storage/logs/laravel.log`.

## Release build (pilot APKs)

Android builds are made by GitHub Actions (`.github/workflows/release-apk.yml`) and come out as two small
signed APKs: `arm64-v8a` for most phones and `armeabi-v7a` for older or low-end phones.

1. **Create a signing key once** and keep a copy offline. Losing it means pilots must uninstall to update.
   ```bash
   keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   base64 -w0 upload-keystore.jks   # paste into the ANDROID_KEYSTORE_BASE64 secret
   ```
2. In the repository's Settings → Secrets and variables → Actions, add:
   - **Secrets:** `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` (`upload`),
     `ANDROID_KEY_PASSWORD`
   - **Variables:** `API_BASE_URL` (e.g. `https://api.example.et/api/v1`), and optionally `FEEDBACK_URL`
     (the pilot Telegram group link, shown as "Send feedback" in Settings)
3. Run **Actions → Release APK → Run workflow**, or push a tag (`git tag v1.0.0 && git push origin v1.0.0`)
   to also attach the APKs to a GitHub release. Bump `version:` in `pubspec.yaml` for each release.
4. Send the APK to pilots (Telegram works well). Install it for them during setup, and check Settings shows
   the version.

**Test APK:** `.github/workflows/test-apk.yml` builds the same app with a throwaway key, on pull requests that
change Android settings or packages, or from the Actions tab. Use it on your own phone only. Uninstall it before
installing the release APK, because the keys differ (that also deletes entries not sent yet).

To build locally, put a `key.properties` (see `android/app/build.gradle.kts`) in `android/` and run
`flutter build apk --release --split-per-abi --dart-define=API_BASE_URL=https://…/api/v1`. Without
`key.properties`, the release build is signed with debug keys (fine for testing, not for pilots).

Release builds talk to the server over HTTPS only. Plain `http` is allowed in debug builds, for the local dev
server.

## Tests

```bash
flutter analyze
flutter test
```

## Push notifications

Push is optional; builds without these settings simply don't use it. In the Firebase console add an Android app
(package name from `android/app/build.gradle.kts`), then pass its values at build time (or set them as GitHub
Actions variables for the release workflow):

```
--dart-define=FIREBASE_API_KEY=… --dart-define=FIREBASE_APP_ID=… \
--dart-define=FIREBASE_SENDER_ID=… --dart-define=FIREBASE_PROJECT_ID=…
```

No `google-services.json` is needed. The server needs the same project's service account (`FCM_CREDENTIALS`).
After login the app asks for notification permission and registers the phone; tapping a notification opens the
repair, lease or screen it is about; alerts that arrive while the app is open show at the bottom of the screen.
Settings → Notifications switches them off. Logging out unregisters the phone.

## Paste a payment SMS

**Where:** in Record payment, and from the Payments tab (the paste icon).

**What happens:** the landlord pastes the Telebirr, CBE, CBE Birr or bank confirmation SMS. The clipboard is read automatically when it opens. `lib/features/payments/domain/payment_sms.dart` then reads the message:
- **Amount:** the amount received, skipping balances, fees and VAT.
- **Reference:** the transaction number or bank reference (for example `FT…`).
- **Date:** day/month, ISO and month-name formats are all read. Ethiopian-calendar dates are converted, and future dates are ignored.
- **Sender:** the name and the phone number, which may be masked (`2519****5678`).
- **Channel:** Telebirr or bank.

It runs on the phone, so it also works offline. Every field is optional, and the form says "Filled in from the SMS" so the landlord checks it before saving.

**Matching the tenant:**
- From the Payments tab, the sender is matched against active leases by phone (masked digits allowed), then name, then amount. A clear match opens Record payment already filled in. Otherwise a list opens with the likely tenants first.
- In Record payment, the form warns when the SMS seems to come from someone other than this lease's tenant.

**Duplicates:** the server refuses a reference already logged for the same channel, ignoring case, and says when and for which tenant it was logged.

