import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../api/api_exception.dart';
import 'async_views.dart';

/// Bottom sheet with a form and a save button that shows server validation errors.
class FormSheet extends StatefulWidget {
  const FormSheet({
    super.key,
    required this.title,
    required this.fieldsBuilder,
    required this.onSave,
    this.saveLabel,
    this.onAnother,
  });

  final String title;

  /// Text on the save button; "Save" when null.
  final String? saveLabel;

  /// Builds the form fields. `errors` holds server validation messages by field name.
  final List<Widget> Function(BuildContext context, Map<String, String> errors)
  fieldsBuilder;

  final Future<void> Function() onSave;

  /// Shows "Save and add another": called after saving, to prepare the fields for the next
  /// one. Returns what to say about the one just saved.
  final String Function()? onAnother;

  @override
  State<FormSheet> createState() => _FormSheetState();
}

class _FormSheetState extends State<FormSheet> {
  final _formKey = GlobalKey<FormState>();
  Map<String, String> _errors = const {};
  String? _error;
  String? _added;
  bool _anyAdded = false;
  bool _saving = false;

  Future<void> _save({bool another = false}) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _errors = const {};
      _error = null;
      _added = null;
    });
    try {
      await widget.onSave();
      if (!mounted) return;
      if (another) {
        setState(() {
          _added = widget.onAnother!();
          _anyAdded = true;
        });
      } else {
        Navigator.of(context).pop(true);
      }
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _errors = e.fieldErrors;
        _error = e.fieldErrors.isEmpty ? friendlyError(context, e) : null;
      });
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteractionIfError,
          key: _formKey,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            children: [
              Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              ...widget.fieldsBuilder(context, _errors),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              if (_added != null) ...[
                const SizedBox(height: 8),
                Text(
                  _added!,
                  key: const Key('addedMessage'),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              if (widget.onAnother != null) ...[
                OutlinedButton(
                  key: const Key('saveAndAddAnother'),
                  onPressed: _saving ? null : () => _save(another: true),
                  child: Text(l10n.saveAndAddAnother),
                ),
                const SizedBox(height: 8),
              ],
              // The fields now hold a suggestion for the next one: saving here would add it.
              if (_anyAdded)
                FilledButton(
                  key: const Key('doneAdding'),
                  onPressed: _saving
                      ? null
                      : () => Navigator.of(context).pop(true),
                  child: Text(l10n.doneAdding),
                )
              else
                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox.square(
                          dimension: 22,
                          child: CircularProgressIndicator(),
                        )
                      : Text(widget.saveLabel ?? l10n.save),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<bool> showFormSheet(BuildContext context, FormSheet sheet) async {
  final saved = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => sheet,
  );
  return saved ?? false;
}

const fieldGap = SizedBox(height: 12);
