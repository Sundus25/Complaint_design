import 'package:flutter/material.dart';

class DropdownButtonField extends StatelessWidget {
  final String label;
  final List<String> options;
  final ValueChanged<String?> onChanged;
  final FormFieldValidator<String>? validator;
  final String? errorText;

  const DropdownButtonField({
    super.key,
    required this.label,
    required this.options,
    required this.onChanged,
    this.errorText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(30),
        color: Colors.white.withOpacity(0.1),
      ),
      child: DropdownButtonFormField<String>(
        isExpanded: true,
        dropdownColor: Colors.white70,
        borderRadius: BorderRadius.circular(20),
        iconEnabledColor: const Color.fromARGB(255, 250, 243, 184),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white70, fontSize: 13.5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 2,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 2,
            ),
          ),
        ),
        items: options
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(
                  e,
                  style: TextStyle(color: const Color.fromARGB(255, 0, 17, 8), fontSize: 13.5),
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
        validator:
            validator ??
            (value) {
              if (value == null || value.trim().isEmpty) {
                return 'الرجاء إدخال $label';
              }
              return null;
            },
      ),
    );
  }
}
