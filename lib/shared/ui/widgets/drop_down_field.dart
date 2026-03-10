import 'package:flutter/material.dart';
import 'package:wayaquick/core/theme/theme_extensions.dart';
import 'package:wayaquick/gen/assets.gen.dart';
import 'package:wayaquick/tooling/preview/app_preview.dart';

import 'svg_icon.dart';

class DropDownField<T> extends StatelessWidget {
  const DropDownField({
    super.key,
    required this.value,
    required this.onChanged,
    required this.items,
    required this.labelOf,
    this.leadingOf,
    this.placeholder,
    this.enabled = true,
    this.validator,
    this.dropdownIcon,
    this.selectedIcon,
  });

  final T? value;
  final ValueChanged<T> onChanged;
  final String? placeholder;
  final List<T> items;
  final String Function(T item) labelOf;
  final Widget? Function(T item)? leadingOf;
  final bool enabled;
  final String? Function(T?)? validator;
  final SvgGenImage? dropdownIcon;
  final SvgGenImage? selectedIcon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return DropdownButtonFormField<T>(
      initialValue: value,
      isExpanded: true,
      borderRadius: BorderRadius.circular(14),
      hint: placeholder == null ? null : Text(placeholder!),
      style: context.textStyles.bodyMedium?.copyWith(color: colors.textPrimary),
      icon: dropdownIcon == null
          ? Icon(Icons.keyboard_arrow_down_rounded, color: colors.textMuted)
          : SvgIcon(dropdownIcon!, size: 20, color: colors.textMuted),
      // decoration: InputDecoration(
      //   contentPadding: const EdgeInsets.symmetric(
      //     horizontal: 12,
      //     vertical: 12,
      //   )
      // ),
      onChanged: enabled
          ? (next) {
              if (next != null) onChanged(next);
            }
          : null,
      items: items.map((item) {
        final isSelected = item == value;
        final leading = leadingOf?.call(item);

        return DropdownMenuItem<T>(
          value: item,
          child: Row(
            spacing: 8,
            children: [
              ?leading,
              Expanded(child: Text(labelOf(item))),
              selectedIcon == null
                  ? Icon(
                      Icons.check,
                      size: 18,
                      color: isSelected
                          ? colors.textPrimary
                          : Colors.transparent,
                    )
                  : SvgIcon(
                      selectedIcon!,
                      size: 18,
                      color: isSelected
                          ? colors.textPrimary
                          : Colors.transparent,
                    ),
            ],
          ),
        );
      }).toList(),
      validator: validator,
      selectedItemBuilder: (_) {
        return items.map((item) {
          final leading = leadingOf?.call(item);
          return Row(
            spacing: 8,
            children: [
              ?leading,
              Expanded(child: Text(labelOf(item))),
            ],
          );
        }).toList();
      },
    );
  }
}

@AppPreview()
Widget dropDownFieldPreview() {
  return DropDownField<String>(
    value: 'Option 2',
    onChanged: (value) {},
    items: ['Option 1', 'Option 2', 'Option 3'],
    labelOf: (item) => item,
    leadingOf: (item) {
      switch (item) {
        case 'Option 1':
          return const CircleAvatar(radius: 10, backgroundColor: Colors.red);
        case 'Option 2':
          return const CircleAvatar(radius: 10, backgroundColor: Colors.green);
        case 'Option 3':
          return const CircleAvatar(radius: 10, backgroundColor: Colors.blue);
        default:
          return null;
      }
    }
  );
}
