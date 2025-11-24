import 'package:flutter/material.dart';

/// Виджет семантики
class SemanticsWidget extends StatelessWidget {
  final Widget child;
  final String? label;
  final String? value;
  final String? hint;
  final bool? button;
  final bool? header;
  final bool? image;
  final bool? textField;
  final bool? link;
  final bool? selected;
  final bool? enabled;
  final bool? checked;
  final bool? toggled;
  final bool? focused;
  final bool? obscured;
  final bool? readOnly;
  final bool? required;
  final bool? hidden;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const SemanticsWidget({
    super.key,
    required this.child,
    this.label,
    this.value,
    this.hint,
    this.button,
    this.header,
    this.image,
    this.textField,
    this.link,
    this.selected,
    this.enabled,
    this.checked,
    this.toggled,
    this.focused,
    this.obscured,
    this.readOnly,
    this.required,
    this.hidden,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      value: value,
      hint: hint,
      button: button,
      header: header,
      image: image,
      textField: textField,
      link: link,
      selected: selected,
      enabled: enabled,
      checked: checked,
      toggled: toggled,
      focused: focused,
      obscured: obscured,
      readOnly: readOnly,
      required: required,
      hidden: hidden,
      onTap: onTap,
      onLongPress: onLongPress,
      child: child,
    );
  }
}

