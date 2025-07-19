import 'package:flutter/material.dart';

class DropdownEntry extends DropdownMenuEntry {
  DropdownEntry({
    required super.value,
    required super.label,
    super.labelWidget,
    super.leadingIcon,
    super.trailingIcon,
    super.enabled = true,
    super.style = const ButtonStyle(alignment: Alignment.center),
  });
}
