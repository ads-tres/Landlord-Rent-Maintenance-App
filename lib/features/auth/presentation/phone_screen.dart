import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/locale_controller.dart';
import '../../../core/theme.dart';
import '../../../core/utils/phone_number.dart';
import '../../../core/widgets/async_views.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/scenes.dart';
import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';

class PhoneScreen extends ConsumerStatefulWidget {
  const PhoneScreen({super.key});

  @override
  ConsumerState<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends ConsumerState<PhoneScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  bool _sending = false;
  String? _serverError;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _serverError = null);
    if (!_formKey.currentState!.validate()) return;

    final phone = normalizeEthiopianPhone(_phone.text)!;
    setState(() => _sending = true);
    try {
      await ref.read(authControllerProvider.notifier).requestCode(phone);
      if (mounted) context.push('/login/code', extra: phone);
    } on ApiException catch (e) {
      setState(
        () =>
            _serverError = e.fieldErrors['phone'] ?? friendlyError(context, e),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeControllerProvider);

    final text = Theme.of(context).textTheme;
    final top = MediaQuery.paddingOf(context).top;

    return Scaffold(
      body: Form(
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        key: _formKey,
        child: LayoutBuilder(
          builder: (context, box) {
            // The picture gives way first when the screen is short or the keyboard is up.
            final picture = (box.maxHeight * .5).clamp(180.0, 460.0);
            return ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(
                  height: picture,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ScenePicture(
                        Scene.building,
                        sky: picture > 300 ? top + 40 : 0,
                      ),
                      Positioned(
                        left: 24,
                        right: 12,
                        top: top + 12,
                        child: Row(
                          children: [
                            const BrandMark(),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                l10n.appName,
                                style: text.titleMedium,
                              ),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: AppTheme.ink,
                                backgroundColor: Colors.white,
                              ),
                              onPressed: () => ref
                                  .read(localeControllerProvider.notifier)
                                  .set(
                                    Locale(
                                      locale.languageCode == 'am' ? 'en' : 'am',
                                    ),
                                  ),
                              child: Text(
                                locale.languageCode == 'am'
                                    ? 'English'
                                    : 'አማርኛ',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Positioned(
                        left: 0,
                        right: 0,
                        bottom: -1,
                        height: 25,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.welcomeHeadline,
                          style: text.headlineLarge?.copyWith(
                            fontSize: 32,
                            height: 38 / 32,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.loginTitle,
                          style: text.bodyLarge?.copyWith(
                            color: AppTheme.slate,
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          key: const Key('phoneField'),
                          controller: _phone,
                          keyboardType: TextInputType.phone,
                          autofillHints: const [AutofillHints.telephoneNumber],
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9+ \-]'),
                            ),
                          ],
                          decoration: InputDecoration(
                            labelText: l10n.phoneLabel,
                            hintText: l10n.phoneHint,
                            prefixIcon: const Icon(Icons.phone_outlined),
                            errorText: _serverError,
                          ),
                          validator: (v) =>
                              normalizeEthiopianPhone(v ?? '') == null
                              ? l10n.phoneInvalid
                              : null,
                          onFieldSubmitted: (_) => _submit(),
                        ),

                        const SizedBox(height: 14),
                        FilledButton(
                          key: const Key('sendCodeButton'),
                          onPressed: _sending ? null : _submit,
                          child: _sending
                              ? const SizedBox.square(
                                  dimension: 22,
                                  child: CircularProgressIndicator(),
                                )
                              : Text(l10n.sendCode),
                        ),

                        const SizedBox(height: 14),
                        Text(
                          l10n.loginSubtitle,
                          textAlign: TextAlign.center,
                          style: text.bodySmall?.copyWith(
                            color: AppTheme.slate,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
