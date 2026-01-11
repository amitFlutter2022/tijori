import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tijori/constants/app_color.dart';

import 'app_font.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final VoidCallback? onTap;
  final TextEditingController? controller;
  final bool isPassword;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool readOnly;
  final bool isRequired;
  final int? maxLines;
  final int? maxLength;
  final bool showCounter;
  final bool transparent;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final FocusNode? focusNode;

  const CustomTextField({
    Key? key,
    required this.label,
    this.hint,
    this.controller,
    this.isRequired = false,
    this.transparent = false,
    this.isPassword = false,
    this.suffixIcon,
    this.prefixIcon,
    this.onTap,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.showCounter = false,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.textInputAction,
    this.onFieldSubmitted,
    this.focusNode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with required asterisk
        if (label.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Row(
              children: [
                Text(label, style: w400_12p(color: const Color(0X33000000))),
                if (isRequired)
                  Text(" *", style: w400_12p(color: AppColor.cFA3A63)),
              ],
            ),
          ),
        // Text Field with rounded background
        GestureDetector(
          onTap:onTap,
          child: Container(
            decoration: BoxDecoration(
              color: transparent ? Colors.transparent : Colors.grey[50],
              borderRadius: BorderRadius.circular(24),
            ),
            child: TextFormField(
              controller: controller,
              obscureText: isPassword,
              keyboardType: keyboardType,
              validator: validator,
              onChanged: onChanged,
              readOnly: readOnly,
              enabled: !readOnly,
              maxLines: isPassword ? 1 : maxLines,
              maxLength: maxLength,
              textCapitalization: textCapitalization,
              inputFormatters: inputFormatters,
              textInputAction: textInputAction,
              onFieldSubmitted: onFieldSubmitted,
              focusNode: focusNode,
              style: w600_14p(),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: w600_14p(color: AppColor.c80000000),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [suffixIcon ?? Container(width: 0)],
                ),
                prefixIcon: prefixIcon,
                counterText: showCounter ? null : '',
                contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 15, 0, 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(
                    color: Color(0xFF4ECDC4),
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Colors.red, width: 1),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Colors.red, width: 1.5),
                ),
                filled: true,
                fillColor: transparent
                    ? Colors.transparent
                    : Colors.black.withOpacity(0.03),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
