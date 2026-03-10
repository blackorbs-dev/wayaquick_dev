import 'package:flutter/material.dart';
import 'package:wayaquick/core/theme/theme_extensions.dart';
import 'package:wayaquick/gen/assets.gen.dart';
import 'package:wayaquick/shared/ui/widgets/text_field_title.dart';
import 'package:wayaquick/tooling/preview/app_preview.dart';

import 'svg_icon.dart';

class TextInputField extends StatefulWidget {
  const TextInputField({
    super.key,
    this.initialValue,
    required this.hint,
    required this.onChanged,
    this.inputType,
    this.inputAction,
    this.maxLines = 1,
    this.validator,
    this.icon,
    this.controller,
    this.enabled = true,
  });

  final String? initialValue;
  final String hint;
  final SvgGenImage? icon;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final int maxLines;
  final TextEditingController? controller;
  final bool enabled;
  final void Function(String value) onChanged;
  final String? Function(String?)? validator;

  @override
  State<TextInputField> createState() => TextInputFieldState();
}

class TextInputFieldState extends State<TextInputField> {
  late bool _obscureText;
  late final TextEditingController _internalController;

  TextEditingController get _c => widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.inputType == TextInputType.visiblePassword;
    _internalController = TextEditingController(
      text: widget.initialValue ?? '',
    );
  }

  @override
  void didUpdateWidget(covariant TextInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller == null) {
      final next = widget.initialValue ?? '';
      if (oldWidget.initialValue != widget.initialValue && _c.text != next) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _c.value = _c.value.copyWith(text: next);
        });
      }
    }
  }

  @override
  void dispose() {
    _internalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return TextFormField(
      controller: _c,
      enabled: widget.enabled,
      style: context.textStyles.bodyMedium?.copyWith(color: colors.textPrimary),
      keyboardType: widget.inputType,
      textInputAction: widget.inputAction,
      validator: widget.validator,
      obscureText: _obscureText,
      minLines: widget.maxLines,
      maxLines: widget.maxLines,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixIcon: widget.icon == null
            ? null
            : Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 6, 12),
                child: SvgIcon(widget.icon!, color: colors.textMuted),
              ),
        suffixIcon: widget.inputType == TextInputType.visiblePassword
            ? IconButton(
                onPressed: () => setState(() => _obscureText = !_obscureText),
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: colors.textMuted,
                ),
              )
            : null,
      ),
      onChanged: widget.onChanged,
    );
  }
}


@AppPreview()
Widget textInputFieldPreview() {
  return Column(
    children: [
      TextFieldTitle(title: 'Email'),
      TextInputField(
        hint: 'Email',
        onChanged: (value) {},
      ),
      TextFieldTitle(title: 'Password'),
      TextInputField(
        hint: 'Password',
        inputType: TextInputType.visiblePassword,
        onChanged: (value) {},
      ),
    ],
  );
}
