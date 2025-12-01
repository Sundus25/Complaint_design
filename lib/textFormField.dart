import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final TextInputType keyboardType;
  final int? minLines;
  final int? maxLines;
  final bool isRequired;
  final bool enabled;
  final double width;
  final FormFieldValidator<String>? validator;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.keyboardType = TextInputType.text,
    this.minLines,
    this.maxLines,
    this.isRequired = true,
    this.enabled = true,
    required this.width,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: TextFormField(
          cursorColor: Colors.white70,
          controller: controller,
          enabled: enabled,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(color: Colors.white70, fontSize: 13.5),
            hintText: hint,
            hintStyle: TextStyle(
              fontSize: 13,
              color: Colors.white70,
              fontWeight: FontWeight.w300,
              fontFamily: 'Zain',
            ),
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
            // focusedBorder: UnderlineInputBorder(
            //   borderSide: BorderSide(color: Colors.white70,width: 2)
            // ),
            // enabledBorder: UnderlineInputBorder(
            //   borderSide: BorderSide(color: Colors.white70,width: 1)
            // )
          ),
          keyboardType: keyboardType,
          minLines: minLines,
          maxLines: maxLines,
          validator:
              validator ??
              (value) {
                if (!enabled) return null;
                if (value == null || value.trim().isEmpty) {
                  return 'الرجاء إدخال $label';
                }

                return null;
              },
        ),
      ),
    );
  }
}
