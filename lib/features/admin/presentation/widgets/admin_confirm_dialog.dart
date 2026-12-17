import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../auth/presentation/controllers/session_controller.dart';

/// Asks the signed-in super admin to confirm a destructive action with their
/// PIN, and optionally by typing [typeToConfirm] (e.g. the restaurant name).
///
/// Returns true only after the PIN was verified. The PIN check shares the
/// unlock screen's attempt limit and cool-down.
Future<bool> showAdminConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String? typeToConfirm,
  Widget? content,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _AdminConfirmDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      typeToConfirm: typeToConfirm,
      content: content,
    ),
  );
  return confirmed ?? false;
}

class _AdminConfirmDialog extends ConsumerStatefulWidget {
  const _AdminConfirmDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.typeToConfirm,
    this.content,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final String? typeToConfirm;
  final Widget? content;

  @override
  ConsumerState<_AdminConfirmDialog> createState() =>
      _AdminConfirmDialogState();
}

class _AdminConfirmDialogState extends ConsumerState<_AdminConfirmDialog> {
  final _pin = TextEditingController();
  final _typed = TextEditingController();
  final _pinFocus = FocusNode();

  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _pin.dispose();
    _typed.dispose();
    _pinFocus.dispose();
    super.dispose();
  }

  bool get _ready {
    final expected = widget.typeToConfirm;
    final typedOk = expected == null || _typed.text.trim() == expected.trim();
    return typedOk && _pin.text.length == AppConfig.pinLength;
  }

  Future<void> _submit() async {
    if (!_ready || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .confirmAdminPin(_pin.text);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      _pin.clear();
      setState(() {
        _busy = false;
        _error = errorMessageOf(e);
      });
      _pinFocus.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final expected = widget.typeToConfirm;
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(widget.message, style: context.text.bodyMedium),
              if (widget.content != null) ...[
                const SizedBox(height: AppSpacing.lg),
                widget.content!,
              ],
              const SizedBox(height: AppSpacing.lg),
              if (expected != null) ...[
                TextField(
                  controller: _typed,
                  enabled: !_busy,
                  autofocus: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: context.l10n.dataTypeNameToConfirm(expected),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              TextField(
                controller: _pin,
                focusNode: _pinFocus,
                enabled: !_busy,
                autofocus: expected == null,
                obscureText: true,
                autocorrect: false,
                enableSuggestions: false,
                keyboardType: TextInputType.number,
                maxLength: AppConfig.pinLength,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: context.l10n.dataAdminPin,
                  helperText: context.l10n.dataAdminPinHelp,
                  errorText: _error,
                  counterText: '',
                ),
                onChanged: (_) => setState(() => _error = null),
                onSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: context.palette.danger,
            foregroundColor: Colors.white,
          ),
          onPressed: _ready && !_busy ? _submit : null,
          child: _busy
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
