import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextfield extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscure;
  final bool enabled;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextfield({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscure = false,
    this.enabled = true,
    this.validator,
    this.suffixIcon,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      enabled: enabled,
      validator: validator,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(labelText: label,
        suffixIcon: suffixIcon,),
    );
  }
}


class CustomDropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<T> items;
  final void Function(T?) onChanged;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final fieldWidth =
        MediaQuery.of(context).size.width - 40;

    return DropdownButtonFormField2<T>(
      value: value,
      isExpanded: true,
      onChanged: onChanged,

      items: items.map((e) {
        return DropdownMenuItem<T>(
          value: e,
          child: Text(
            e.toString(),
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),

      // ✅ Match TextField decoration
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        // ⭐ reduce vertical padding
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
      ),

      // ✅ Match TextField height
      buttonStyleData: const ButtonStyleData(
        height: 30, // ⭐ reduce from 56 → 48–50
        padding: EdgeInsets.symmetric(horizontal: 12),
      ),

      dropdownStyleData: DropdownStyleData(
        maxHeight: 260,
        width: fieldWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      menuItemStyleData: const MenuItemStyleData(
        height: 44,
        padding: EdgeInsets.symmetric(horizontal: 12),
      ),

      iconStyleData: const IconStyleData(
        icon: Icon(Icons.keyboard_arrow_down),
      ),
    );
  }
}






